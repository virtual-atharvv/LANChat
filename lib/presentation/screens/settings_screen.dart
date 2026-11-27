import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lanchat/presentation/providers/app_providers.dart';
import 'package:qr_flutter/qr_flutter.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final boot = ref.watch(bootstrapProvider).valueOrNull;
    if (boot == null) return const SizedBox.shrink();

    return Scaffold(
      appBar: AppBar(title: const Text('Settings & Identity')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundColor: Color(boot.avatarColor),
              child: Text(
                boot.displayName.characters.first.toUpperCase(),
                style: const TextStyle(color: Colors.black),
              ),
            ),
            title: Text(boot.displayName),
            subtitle: Text('Peer ID: ${boot.identity.peerId}'),
          ),
          const Divider(height: 32),
          Text('Your Verification QR',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          Center(
            child: QrImageView(
              data: boot.identity.fingerprint,
              size: 180,
              backgroundColor: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          SelectableText(
            boot.identity.fingerprint,
            textAlign: TextAlign.center,
            style: const TextStyle(fontFamily: 'monospace'),
          ),
          const Divider(height: 32),
          const ListTile(
            leading: Icon(Icons.enhanced_encryption_rounded),
            title: Text('Database Encryption'),
            subtitle: Text('SQLCipher AES-256 (Keystore/Keychain backed)'),
          ),
          const ListTile(
            leading: Icon(Icons.notifications_active_outlined),
            title: Text('Background Mesh Service'),
            subtitle: Text('Persistent foreground service active'),
          ),
        ],
      ),
    );
  }
}
