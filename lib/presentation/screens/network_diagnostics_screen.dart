import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lanchat/domain/repositories/discovery_repository.dart';
import 'package:lanchat/presentation/providers/app_providers.dart';

class NetworkDiagnosticsScreen extends ConsumerStatefulWidget {
  const NetworkDiagnosticsScreen({super.key});

  @override
  ConsumerState<NetworkDiagnosticsScreen> createState() =>
      _NetworkDiagnosticsScreenState();
}

class _NetworkDiagnosticsScreenState
    extends ConsumerState<NetworkDiagnosticsScreen> {
  NetworkDiagnostics? _diag;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  Future<void> _refresh() async {
    final boot = ref.read(bootstrapProvider).valueOrNull;
    if (boot == null) return;
    setState(() => _loading = true);
    final result = await boot.discoveryRepository.runDiagnostics();
    if (mounted) {
      setState(() {
        _diag = result;
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final d = _diag;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Network Diagnostics'),
        actions: [
          IconButton(
            tooltip: 'Re-run probe',
            onPressed: _loading ? null : _refresh,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: d == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (d.clientIsolationSuspected)
                  Card(
                    color: scheme.errorContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.shield_outlined, color: scheme.error),
                              const SizedBox(width: 8),
                              Text(
                                'Wi-Fi Client Isolation Detected',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Your router is blocking direct device-to-device packets. '
                            'Fix: Enable a mobile hotspot on one phone and connect other devices to it, '
                            'or disable AP/Client Isolation in router settings.',
                          ),
                        ],
                      ),
                    ),
                  ),
                _StatusTile('Wi-Fi SSID', d.wifiName ?? 'Unknown / Hotspot'),
                _StatusTile('Local IPv4', d.localIp ?? 'Not connected'),
                _StatusTile('WebSocket Port', ':${d.wsServerPort}'),
                _StatusTile(
                  'Android MulticastLock',
                  d.multicastLockHeld ? 'Held (Active)' : 'Not Held',
                ),
                _StatusTile(
                  'mDNS (_lanchat._tcp)',
                  d.mdnsActive ? 'Running' : 'Inactive',
                ),
                _StatusTile(
                  'UDP Multicast Beacon',
                  d.udpBeaconActive ? 'Broadcasting (3s)' : 'Inactive',
                ),
                _StatusTile('Active Nearby Peers', '${d.activePeerCount}'),
              ],
            ),
    );
  }
}

class _StatusTile extends StatelessWidget {
  const _StatusTile(this.label, this.value);
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(label),
      trailing: Text(
        value,
        style: const TextStyle(fontFamily: 'monospace'),
      ),
    );
  }
}
