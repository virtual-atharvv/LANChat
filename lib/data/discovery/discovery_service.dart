import 'dart:async';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:lanchat/core/constants/app_constants.dart';
import 'package:lanchat/core/utils/logger.dart';
import 'package:lanchat/data/discovery/mdns_discovery.dart';
import 'package:lanchat/data/discovery/udp_beacon_discovery.dart';
import 'package:lanchat/domain/entities/peer.dart';

/// Coordinates 3-tier peer discovery (mDNS -> UDP Multicast -> Manual/QR)
/// and tracks peer liveness with stale-peer pruning.
final class DiscoveryService {
  DiscoveryService({
    MdnsDiscovery? mdns,
    UdpBeaconDiscovery? udp,
  })  : _mdns = mdns ?? MdnsDiscovery(),
        _udp = udp ?? UdpBeaconDiscovery();

  static const MethodChannel _multicastChannel =
      MethodChannel(AppConstants.multicastChannel);

  final MdnsDiscovery _mdns;
  final UdpBeaconDiscovery _udp;
  final Map<String, Peer> _peers = {};
  final StreamController<List<Peer>> _peersController =
      StreamController<List<Peer>>.broadcast();

  StreamSubscription<Peer>? _mdnsSub;
  StreamSubscription<Peer>? _udpSub;
  Timer? _pruneTimer;

  bool get isMdnsActive => _mdns.isActive;
  bool get isUdpActive => _udp.isActive;
  List<Peer> get currentPeers => _peers.values.toList(growable: false);
  Stream<List<Peer>> get peersStream => _peersController.stream;

  Future<bool> acquireMulticastLock() async {
    if (!Platform.isAndroid) return true;
    try {
      return await _multicastChannel.invokeMethod<bool>('acquire') ?? false;
    } catch (e) {
      AppLogger.warn('MulticastLock', 'Failed to acquire MulticastLock', e);
      return false;
    }
  }

  Future<bool> isMulticastLockHeld() async {
    if (!Platform.isAndroid) return true;
    try {
      return await _multicastChannel.invokeMethod<bool>('isHeld') ?? false;
    } catch (_) {
      return false;
    }
  }

  Future<void> start({
    required String localPeerId,
    required String displayName,
    required int avatarColor,
    required String fingerprint,
    required int listenPort,
  }) async {
    await stop();
    await acquireMulticastLock();

    _mdnsSub = _mdns.discoveredPeers.listen(_upsertPeer);
    _udpSub = _udp.discoveredPeers.listen(_upsertPeer);

    await Future.wait([
      _mdns.start(
        localPeerId: localPeerId,
        displayName: displayName,
        avatarColor: avatarColor,
        fingerprint: fingerprint,
        listenPort: listenPort,
      ),
      _udp.start(
        localPeerId: localPeerId,
        displayName: displayName,
        avatarColor: avatarColor,
        listenPort: listenPort,
      ),
    ]);

    _pruneTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      _pruneStalePeers();
    });
  }

  Peer? addManualPeer(Uri joinUri) {
    if (joinUri.scheme != 'lanchat' || joinUri.host != 'join') return null;
    final ip = joinUri.queryParameters['ip'];
    final port = int.tryParse(joinUri.queryParameters['port'] ?? '');
    final id = joinUri.queryParameters['id'];
    if (ip == null || ip.isEmpty || port == null || id == null || id.isEmpty) {
      return null;
    }

    final peer = Peer(
      peerId: id,
      displayName: joinUri.queryParameters['name'] ?? 'Peer ${id.substring(0, 6)}',
      avatarColor: 0xFF00D2A0,
      ed25519PublicKey: Uint8List(0),
      fingerprint: joinUri.queryParameters['fp'] ?? '',
      ipAddress: ip,
      port: port,
      isOnline: true,
      isHost: false,
      hostEpoch: 0,
      lastSeenAt: DateTime.now(),
      discoverySource: DiscoverySource.manualOrQr,
    );
    _upsertPeer(peer);
    return peer;
  }

  void _upsertPeer(Peer incoming) {
    final existing = _peers[incoming.peerId];
    if (existing != null) {
      _peers[incoming.peerId] = existing.copyWith(
        displayName: incoming.displayName,
        avatarColor: incoming.avatarColor,
        ipAddress: incoming.ipAddress,
        port: incoming.port,
        isOnline: true,
        isHost: incoming.isHost || existing.isHost,
        hostEpoch: incoming.hostEpoch > existing.hostEpoch
            ? incoming.hostEpoch
            : existing.hostEpoch,
        lastSeenAt: DateTime.now(),
        fingerprint: incoming.fingerprint.isNotEmpty
            ? incoming.fingerprint
            : existing.fingerprint,
      );
    } else {
      _peers[incoming.peerId] = incoming;
    }
    _emit();
  }

  void _pruneStalePeers() {
    final cutoff = DateTime.now().subtract(AppConstants.peerStaleTimeout);
    var changed = false;
    for (final entry in _peers.entries.toList()) {
      if (entry.value.isOnline && entry.value.lastSeenAt.isBefore(cutoff)) {
        _peers[entry.key] = entry.value.copyWith(isOnline: false);
        changed = true;
      }
    }
    if (changed) _emit();
  }

  void _emit() {
    if (!_peersController.isClosed) {
      _peersController.add(_peers.values.toList(growable: false));
    }
  }

  Future<void> stop() async {
    _pruneTimer?.cancel();
    _pruneTimer = null;
    await _mdnsSub?.cancel();
    _mdnsSub = null;
    await _udpSub?.cancel();
    _udpSub = null;
    await _mdns.stop();
    await _udp.stop();
    if (Platform.isAndroid) {
      try {
        await _multicastChannel.invokeMethod<bool>('release');
      } catch (_) {}
    }
  }

  Future<void> dispose() async {
    await stop();
    await _mdns.dispose();
    await _udp.dispose();
    await _peersController.close();
  }
}
