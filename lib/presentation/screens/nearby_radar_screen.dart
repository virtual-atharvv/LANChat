import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lanchat/domain/entities/peer.dart';
import 'package:lanchat/domain/entities/room.dart';
import 'package:lanchat/presentation/providers/app_providers.dart';
import 'package:lanchat/presentation/widgets/radar_painter.dart';
import 'package:lanchat/presentation/widgets/skeleton_loader.dart';

class NearbyRadarScreen extends ConsumerStatefulWidget {
  const NearbyRadarScreen({super.key});

  @override
  ConsumerState<NearbyRadarScreen> createState() => _NearbyRadarScreenState();
}

class _NearbyRadarScreenState extends ConsumerState<NearbyRadarScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _radarController;

  @override
  void initState() {
    super.initState();
    _radarController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
  }

  @override
  void dispose() {
    _radarController.dispose();
    super.dispose();
  }

  Future<void> _showManualJoinDialog() async {
    final ipController = TextEditingController();
    final portController = TextEditingController(text: '45820');
    final idController = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Connect by IP'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: ipController,
              decoration: const InputDecoration(labelText: 'Peer IP Address'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: portController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Port'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: idController,
              decoration: const InputDecoration(labelText: 'Peer ID'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Connect'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      final boot = ref.read(bootstrapProvider).valueOrNull;
      final uri = Uri(
        scheme: 'lanchat',
        host: 'join',
        queryParameters: {
          'ip': ipController.text.trim(),
          'port': portController.text.trim(),
          'id': idController.text.trim(),
        },
      );
      await boot?.discoveryRepository.addManualPeer(uri);
    }
    ipController.dispose();
    portController.dispose();
    idController.dispose();
  }

  Future<void> _openDirectChat(Peer peer) async {
    final boot = ref.read(bootstrapProvider).valueOrNull;
    if (boot == null) return;
    await boot.meshTransport.connectToPeer(peer);
    final room = await boot.chatRepository.createRoom(
      name: peer.displayName,
      type: RoomType.directMessage,
      hostPeerId: peer.peerId,
    );
    if (mounted) {
      await context.push('/chat/${room.roomId}?name=${Uri.encodeComponent(room.name)}');
    }
  }

  @override
  Widget build(BuildContext context) {
    final peersAsync = ref.watch(peersStreamProvider);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nearby Mesh'),
        actions: [
          IconButton(
            tooltip: 'Manual IP Join',
            icon: const Icon(Icons.add_link_rounded),
            onPressed: _showManualJoinDialog,
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 200,
            child: AnimatedBuilder(
              animation: _radarController,
              builder: (_, __) => CustomPaint(
                size: const Size(200, 200),
                painter: RadarPainter(
                  sweepAngle: _radarController.value * 2 * pi,
                  accentColor: scheme.primary,
                ),
                child: Center(
                  child: CircleAvatar(
                    radius: 20,
                    backgroundColor: scheme.primaryContainer,
                    child: Icon(Icons.wifi_tethering_rounded,
                        color: scheme.primary),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: peersAsync.when(
              loading: () => const SkeletonLoader(),
              error: (e, _) => Center(child: Text('Discovery error: $e')),
              data: (peers) {
                if (peers.isEmpty) {
                  return const Center(
                    child: Text('Scanning local Wi-Fi for peers...'),
                  );
                }
                return ListView.builder(
                  itemCount: peers.length,
                  itemBuilder: (context, i) {
                    final peer = peers[i];
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Color(peer.avatarColor),
                        child: Text(
                          peer.displayName.characters.first.toUpperCase(),
                          style: const TextStyle(color: Colors.black),
                        ),
                      ),
                      title: Row(
                        children: [
                          Text(peer.displayName),
                          if (peer.trustStatus == TrustStatus.verified)
                            Padding(
                              padding: const EdgeInsets.only(left: 6),
                              child: Icon(Icons.verified_rounded,
                                  size: 16, color: scheme.primary),
                            ),
                          if (peer.trustStatus == TrustStatus.keyChanged)
                            Padding(
                              padding: const EdgeInsets.only(left: 6),
                              child: Icon(Icons.warning_amber_rounded,
                                  size: 16, color: scheme.error),
                            ),
                        ],
                      ),
                      subtitle: Text(
                        '${peer.ipAddress}:${peer.port} • ${peer.isOnline ? "Online" : "Offline"}',
                      ),
                      trailing: IconButton(
                        tooltip: 'Verify Peer',
                        icon: const Icon(Icons.qr_code_2_rounded),
                        onPressed: () => context.push('/peer/${peer.peerId}'),
                      ),
                      onTap: () => _openDirectChat(peer),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
