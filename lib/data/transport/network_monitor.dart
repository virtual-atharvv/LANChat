import 'dart:async';
import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:lanchat/core/utils/logger.dart';

/// Monitors Wi-Fi / hotspot transitions and probes for Wi-Fi client isolation.
final class NetworkMonitor {
  NetworkMonitor({
    Connectivity? connectivity,
    NetworkInfo? networkInfo,
  })  : _connectivity = connectivity ?? Connectivity(),
        _networkInfo = networkInfo ?? NetworkInfo();

  final Connectivity _connectivity;
  final NetworkInfo _networkInfo;

  StreamSubscription<List<ConnectivityResult>>? _sub;
  final StreamController<String?> _ipChangeController =
      StreamController<String?>.broadcast();
  String? _lastIp;

  Stream<String?> get onIpChanged => _ipChangeController.stream;

  Future<void> start() async {
    _lastIp = await getLocalIp();
    _sub = _connectivity.onConnectivityChanged.listen((_) async {
      final newIp = await getLocalIp();
      if (newIp != _lastIp) {
        _lastIp = newIp;
        AppLogger.info('Network', 'Local IP changed -> ${newIp ?? "none"}');
        if (!_ipChangeController.isClosed) {
          _ipChangeController.add(newIp);
        }
      }
    });
  }

  Future<String?> getWifiName() async {
    try {
      return await _networkInfo.getWifiName();
    } catch (_) {
      return null;
    }
  }

  Future<String?> getLocalIp() async {
    try {
      final wifiIp = await _networkInfo.getWifiIP();
      if (wifiIp != null && wifiIp.isNotEmpty) return wifiIp;
    } catch (_) {}

    // Fallback: enumerate non-loopback IPv4 interfaces (covers hotspot host mode)
    try {
      final interfaces = await NetworkInterface.list(
        type: InternetAddressType.IPv4,
        includeLinkLocal: false,
      );
      for (final iface in interfaces) {
        for (final addr in iface.addresses) {
          if (!addr.isLoopback) return addr.address;
        }
      }
    } catch (_) {}
    return null;
  }

  /// Probes whether a discovered peer's TCP port is actually reachable.
  /// If mDNS/UDP sees peers or manual IP fails with EHOSTUNREACH/ETIMEDOUT,
  /// Wi-Fi AP/Client Isolation is likely active.
  Future<bool> probePeerReachable(
    String ip,
    int port, {
    Duration timeout = const Duration(seconds: 2),
  }) async {
    try {
      final socket = await Socket.connect(ip, port, timeout: timeout);
      await socket.close();
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> dispose() async {
    await _sub?.cancel();
    await _ipChangeController.close();
  }
}
