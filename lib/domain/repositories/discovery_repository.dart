import 'package:lanchat/domain/entities/peer.dart';

/// Diagnostic snapshot of local networking, permissions, and isolation state.
final class NetworkDiagnostics {
  const NetworkDiagnostics({
    required this.wifiName,
    required this.localIp,
    required this.isWifiConnected,
    required this.multicastLockHeld,
    required this.mdnsActive,
    required this.udpBeaconActive,
    required this.clientIsolationSuspected,
    required this.activePeerCount,
    required this.wsServerPort,
  });

  final String? wifiName;
  final String? localIp;
  final bool isWifiConnected;
  final bool multicastLockHeld;
  final bool mdnsActive;
  final bool udpBeaconActive;
  final bool clientIsolationSuspected;
  final int activePeerCount;
  final int wsServerPort;
}

/// Abstract contract for LAN peer discovery and network diagnostics.
abstract interface class DiscoveryRepository {
  Stream<List<Peer>> watchPeers();
  Future<void> startDiscovery({
    required String localPeerId,
    required String displayName,
    required int avatarColor,
    required String fingerprint,
    required int listenPort,
  });
  Future<void> stopDiscovery();
  Future<Peer?> addManualPeer(Uri joinUri);
  Future<NetworkDiagnostics> runDiagnostics();
  Future<void> dispose();
}
