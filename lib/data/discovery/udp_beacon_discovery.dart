import 'dart:async';
import 'dart:io';
import 'dart:typed_data';
import 'package:fixnum/fixnum.dart';
import 'package:lanchat/core/constants/app_constants.dart';
import 'package:lanchat/core/utils/logger.dart';
import 'package:lanchat/data/protocol/frame_codec.dart';
import 'package:lanchat/data/protocol/lanchat_pb.dart';
import 'package:lanchat/domain/entities/peer.dart';

/// Fallback LAN discovery using UDP multicast beacons (239.255.77.1:45821)
/// broadcast every 3 seconds.
final class UdpBeaconDiscovery {
  UdpBeaconDiscovery({FrameCodec codec = const FrameCodec()}) : _codec = codec;

  final FrameCodec _codec;
  RawDatagramSocket? _socket;
  Timer? _beaconTimer;
  StreamSubscription<RawSocketEvent>? _sub;
  final StreamController<Peer> _peerController = StreamController<Peer>.broadcast();
  bool _active = false;

  bool get isActive => _active;
  Stream<Peer> get discoveredPeers => _peerController.stream;

  Future<void> start({
    required String localPeerId,
    required String displayName,
    required int avatarColor,
    required int listenPort,
  }) async {
    await stop();
    try {
      final group = InternetAddress(AppConstants.udpMulticastAddress);
      final socket = await RawDatagramSocket.bind(
        InternetAddress.anyIPv4,
        AppConstants.udpMulticastPort,
        reuseAddress: true,
        reusePort: true,
      );
      socket.multicastLoopback = false;
      socket.multicastHops = 1;
      socket.joinMulticast(group);
      _socket = socket;

      _sub = socket.listen((event) {
        if (event != RawSocketEvent.read) return;
        final datagram = socket.receive();
        if (datagram == null) return;
        _handleDatagram(datagram, localPeerId);
      });

      void sendBeacon() {
        final presence = PresencePayload()
          ..displayName = displayName
          ..avatarColor = avatarColor
          ..isOnline = true
          ..listenPort = listenPort;

        final frame = LanFrame()
          ..protocolVersion = AppConstants.protocolVersion
          ..type = FrameType.presence
          ..senderId = localPeerId
          ..lamportClock = Int64.ZERO
          ..payload = presence.writeToBuffer();

        final bytes = _codec.encode(frame);
        socket.send(bytes, group, AppConstants.udpMulticastPort);
      }

      sendBeacon();
      _beaconTimer = Timer.periodic(AppConstants.udpBeaconInterval, (_) {
        sendBeacon();
      });
      _active = true;
      AppLogger.info('UDP', 'Multicast beacon active on ${AppConstants.udpMulticastAddress}:${AppConstants.udpMulticastPort}');
    } catch (e) {
      _active = false;
      AppLogger.warn('UDP', 'Multicast beacon unavailable', e);
    }
  }

  void _handleDatagram(Datagram datagram, String localPeerId) {
    try {
      final frame = _codec.decode(Uint8List.fromList(datagram.data));
      if (frame.type != FrameType.presence || frame.senderId == localPeerId) {
        return;
      }
      final presence = PresencePayload.fromBuffer(frame.payload);
      if (presence.listenPort <= 0 || presence.listenPort > 65535) return;

      _peerController.add(
        Peer(
          peerId: frame.senderId,
          displayName: presence.displayName.isEmpty
              ? 'Peer ${frame.senderId.substring(0, 6)}'
              : presence.displayName,
          avatarColor: presence.avatarColor,
          ed25519PublicKey: Uint8List(0),
          fingerprint: '',
          ipAddress: datagram.address.address,
          port: presence.listenPort,
          isOnline: presence.isOnline,
          isHost: presence.isHost,
          hostEpoch: presence.hostEpoch.toInt(),
          lastSeenAt: DateTime.now(),
          discoverySource: DiscoverySource.udpMulticast,
        ),
      );
    } catch (_) {
      // Drop malformed or foreign multicast packets silently.
    }
  }

  Future<void> stop() async {
    _active = false;
    _beaconTimer?.cancel();
    _beaconTimer = null;
    await _sub?.cancel();
    _sub = null;
    _socket?.close();
    _socket = null;
  }

  Future<void> dispose() async {
    await stop();
    await _peerController.close();
  }
}
