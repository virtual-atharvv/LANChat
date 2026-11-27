import 'package:lanchat/data/discovery/discovery_service.dart';
import 'package:lanchat/data/transport/mesh_transport.dart';
import 'package:lanchat/data/transport/network_monitor.dart';
import 'package:lanchat/domain/entities/peer.dart';
import 'package:lanchat/domain/repositories/discovery_repository.dart';

final class DiscoveryRepositoryImpl implements DiscoveryRepository {
  DiscoveryRepositoryImpl({
    required DiscoveryService discoveryService,
    required NetworkMonitor networkMonitor,
    required MeshTransport meshTransport,
  })  : _discovery = discoveryService,
        _network = networkMonitor,
        _transport = meshTransport;

  final DiscoveryService _discovery;
  final NetworkMonitor _network;
  final MeshTransport _transport;

  @override
  Stream<List<Peer>> watchPeers() => _discovery.peersStream;

  @override
  Future<void> startDiscovery({
    required String localPeerId,
    required String displayName,
    required int avatarColor,
    required String fingerprint,
    required int listenPort,
  }) async {
    await _network.start();
    await _discovery.start(
      localPeerId: localPeerId,
      displayName: displayName,
      avatarColor: avatarColor,
      fingerprint: fingerprint,
      listenPort: listenPort,
    );
  }

  @override
  Future<void> stopDiscovery() => _discovery.stop();

  @override
  Future<Peer?> addManualPeer(Uri joinUri) async {
    final peer = _discovery.addManualPeer(joinUri);
    if (peer != null) {
      await _transport.connectToPeer(peer);
    }
    return peer;
  }

  @override
  Future<NetworkDiagnostics> runDiagnostics() async {
    final wifiName = await _network.getWifiName();
    final localIp = await _network.getLocalIp();
    final multicastHeld = await _discovery.isMulticastLockHeld();
    final peers = _discovery.currentPeers;

    var isolationSuspected = false;
    if (peers.isNotEmpty) {
      final first = peers.first;
      final reachable = await _network.probePeerReachable(first.ipAddress, first.port);
      isolationSuspected = !reachable;
    }

    return NetworkDiagnostics(
      wifiName: wifiName,
      localIp: localIp,
      isWifiConnected: localIp != null,
      multicastLockHeld: multicastHeld,
      mdnsActive: _discovery.isMdnsActive,
      udpBeaconActive: _discovery.isUdpActive,
      clientIsolationSuspected: isolationSuspected,
      activePeerCount: peers.where((p) => p.isOnline).length,
      wsServerPort: _transport.boundPort,
    );
  }

  @override
  Future<void> dispose() async {
    await _discovery.dispose();
    await _network.dispose();
  }
}
