import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'package:lanchat/core/constants/app_constants.dart';
import 'package:lanchat/core/utils/logger.dart';
import 'package:lanchat/domain/entities/peer.dart';
import 'package:nsd/nsd.dart' as nsd;

/// Primary LAN peer discovery via mDNS / DNS-SD (`_lanchat._tcp`).
final class MdnsDiscovery {
  nsd.Registration? _registration;
  nsd.Discovery? _discovery;
  final StreamController<Peer> _peerController = StreamController<Peer>.broadcast();
  bool _active = false;

  bool get isActive => _active;
  Stream<Peer> get discoveredPeers => _peerController.stream;

  Future<void> start({
    required String localPeerId,
    required String displayName,
    required int avatarColor,
    required String fingerprint,
    required int listenPort,
  }) async {
    await stop();
    try {
      _registration = await nsd.register(
        nsd.Service(
          name: 'lanchat-${localPeerId.substring(0, 8)}',
          type: AppConstants.mdnsServiceType,
          port: listenPort,
          txt: {
            'id': Uint8List.fromList(utf8.encode(localPeerId)),
            'name': Uint8List.fromList(utf8.encode(displayName)),
            'color': Uint8List.fromList(utf8.encode(avatarColor.toString())),
            'fp': Uint8List.fromList(utf8.encode(fingerprint)),
            'v': Uint8List.fromList(utf8.encode(AppConstants.protocolVersion.toString())),
          },
        ),
      );

      _discovery = await nsd.startDiscovery(
        AppConstants.mdnsServiceType,
        ipLookupType: nsd.IpLookupType.v4,
      );
      _discovery?.addServiceListener((service, status) {
        if (status != nsd.ServiceStatus.found) return;
        final txt = service.txt;
        if (txt == null) return;

        final idBytes = txt['id'];
        if (idBytes == null) return;
        final peerId = utf8.decode(idBytes, allowMalformed: true);
        if (peerId.isEmpty || peerId == localPeerId) return;

        final host = service.addresses?.firstOrNull?.address ?? service.host;
        final port = service.port;
        if (host == null || port == null || port <= 0) return;

        final name = txt['name'] != null
            ? utf8.decode(txt['name']!, allowMalformed: true)
            : 'Peer ${peerId.substring(0, 6)}';
        final color = int.tryParse(
              txt['color'] != null ? utf8.decode(txt['color']!) : '',
            ) ??
            0xFF00D2A0;
        final fp = txt['fp'] != null ? utf8.decode(txt['fp']!) : '';

        _peerController.add(
          Peer(
            peerId: peerId,
            displayName: name,
            avatarColor: color,
            ed25519PublicKey: Uint8List(0),
            fingerprint: fp,
            ipAddress: host,
            port: port,
            isOnline: true,
            isHost: false,
            hostEpoch: 0,
            lastSeenAt: DateTime.now(),
            discoverySource: DiscoverySource.mdns,
          ),
        );
      });
      _active = true;
      AppLogger.info('mDNS', 'Started NSD service ${AppConstants.mdnsServiceType}:$listenPort');
    } catch (e, st) {
      _active = false;
      AppLogger.warn('mDNS', 'Failed to start NSD discovery', e);
      AppLogger.error('mDNS', 'Stack', e, st);
    }
  }

  Future<void> stop() async {
    _active = false;
    final disc = _discovery;
    _discovery = null;
    if (disc != null) {
      try {
        await nsd.stopDiscovery(disc);
      } catch (_) {}
    }
    final reg = _registration;
    _registration = null;
    if (reg != null) {
      try {
        await nsd.unregister(reg);
      } catch (_) {}
    }
  }

  Future<void> dispose() async {
    await stop();
    await _peerController.close();
  }
}
