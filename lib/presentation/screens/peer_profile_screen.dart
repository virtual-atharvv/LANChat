import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lanchat/domain/entities/peer.dart';
import 'package:lanchat/presentation/providers/app_providers.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:qr_flutter/qr_flutter.dart';

class PeerProfileScreen extends ConsumerWidget {
  const PeerProfileScreen({super.key, required this.peerId});

  final String peerId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final peers = ref.watch(peersStreamProvider).valueOrNull ?? const [];
    final peer = peers.where((p) => p.peerId == peerId).firstOrNull;
    final scheme = Theme.of(context).colorScheme;

    if (peer == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Peer Profile')),
        body: const Center(child: Text('Peer not currently in cache')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(peer.displayName)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          if (peer.trustStatus == TrustStatus.keyChanged)
            Card(
              color: scheme.errorContainer,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(Icons.warning_amber_rounded, color: scheme.error),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'SECURITY WARNING: This peer\'s identity key changed! Verify their fingerprint in person before trusting.',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 16),
          Center(
            child: QrImageView(
              data: peer.toJoinUri(),
              size: 200,
              backgroundColor: Colors.white,
            ),
          ),
          const SizedBox(height: 20),
          Text('Safety Fingerprint',
              style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: 8),
          SelectableText(
            peer.fingerprint.isEmpty ? 'Pending handshake' : peer.fingerprint,
            style: const TextStyle(fontFamily: 'monospace', fontSize: 16),
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: () async {
              final scanned = await Navigator.of(context).push<String>(
                MaterialPageRoute(builder: (_) => const _QrVerifyScanner()),
              );
              if (scanned == null || !context.mounted) return;
              final uri = Uri.tryParse(scanned);
              final fp = uri?.queryParameters['fp'] ?? scanned;
              final ok = await ref
                  .read(bootstrapProvider)
                  .valueOrNull
                  ?.securityRepository
                  .verifyPeerFingerprint(
                    peerId: peer.peerId,
                    scannedFingerprint: fp,
                  );
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(ok == true
                        ? 'Peer verified!'
                        : 'Fingerprint mismatch!'),
                  ),
                );
              }
            },
            icon: const Icon(Icons.qr_code_scanner_rounded),
            label: const Text('Scan Peer QR to Verify'),
          ),
        ],
      ),
    );
  }
}

class _QrVerifyScanner extends StatelessWidget {
  const _QrVerifyScanner();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scan Fingerprint QR')),
      body: MobileScanner(
        onDetect: (capture) {
          final code = capture.barcodes.firstOrNull?.rawValue;
          if (code != null) {
            Navigator.of(context).pop(code);
          }
        },
      ),
    );
  }
}
