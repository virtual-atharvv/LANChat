import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lanchat/domain/entities/room.dart';
import 'package:lanchat/presentation/providers/app_providers.dart';

class RoomCreatorScreen extends ConsumerStatefulWidget {
  const RoomCreatorScreen({super.key});

  @override
  ConsumerState<RoomCreatorScreen> createState() => _RoomCreatorScreenState();
}

class _RoomCreatorScreenState extends ConsumerState<RoomCreatorScreen> {
  final _nameController = TextEditingController();
  final _passphraseController = TextEditingController();
  bool _hostRelay = true;
  int _ttlSeconds = 0;

  @override
  void dispose() {
    _nameController.dispose();
    _passphraseController.dispose();
    super.dispose();
  }

  Future<void> _create() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;
    final boot = ref.read(bootstrapProvider).valueOrNull;
    if (boot == null) return;

    if (_hostRelay) {
      boot.meshTransport.setHostMode(true);
    }

    final pass = _passphraseController.text.trim();
    final room = await boot.chatRepository.createRoom(
      name: name,
      type: RoomType.privateRoom,
      hostPeerId: boot.identity.peerId,
      defaultTtlSeconds: _ttlSeconds,
      passphrase: pass.isEmpty ? null : pass,
    );
    if (pass.isNotEmpty) {
      await boot.securityRepository.derivePassphraseRoomKey(
        roomId: room.roomId,
        passphrase: pass,
      );
    }
    if (mounted) {
      context.pop();
      await context.push('/chat/${room.roomId}?name=${Uri.encodeComponent(room.name)}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Room')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Room Name',
              hintText: 'e.g. Ops Mesh',
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _passphraseController,
            obscureText: true,
            decoration: const InputDecoration(
              labelText: 'Optional Passphrase (Argon2id)',
              hintText: 'Leave blank for open room',
            ),
          ),
          const SizedBox(height: 16),
          SwitchListTile(
            title: const Text('Host Relay Mode'),
            subtitle: const Text(
              'Act as encrypted relay for peers behind partial client isolation',
            ),
            value: _hostRelay,
            onChanged: (v) => setState(() => _hostRelay = v),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<int>(
            value: _ttlSeconds,
            decoration: const InputDecoration(
              labelText: 'Disappearing Message TTL',
            ),
            items: const [
              DropdownMenuItem(value: 0, child: Text('Off (Persistent)')),
              DropdownMenuItem(value: 30, child: Text('30 seconds')),
              DropdownMenuItem(value: 300, child: Text('5 minutes')),
              DropdownMenuItem(value: 3600, child: Text('1 hour')),
              DropdownMenuItem(value: 86400, child: Text('24 hours')),
            ],
            onChanged: (v) => setState(() => _ttlSeconds = v ?? 0),
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: _create,
            icon: const Icon(Icons.check_rounded),
            label: const Text('Create Encrypted Room'),
          ),
        ],
      ),
    );
  }
}
