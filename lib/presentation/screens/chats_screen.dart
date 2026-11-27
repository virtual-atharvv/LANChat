import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lanchat/domain/entities/message.dart';
import 'package:lanchat/domain/entities/room.dart';
import 'package:lanchat/presentation/providers/app_providers.dart';
import 'package:lanchat/presentation/widgets/skeleton_loader.dart';

class ChatsScreen extends ConsumerStatefulWidget {
  const ChatsScreen({super.key});

  @override
  ConsumerState<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends ConsumerState<ChatsScreen> {
  String _searchQuery = '';
  List<ChatMessage> _searchResults = const [];

  Future<void> _runSearch(String query) async {
    setState(() => _searchQuery = query);
    final boot = ref.read(bootstrapProvider).valueOrNull;
    if (boot == null || query.trim().isEmpty) {
      setState(() => _searchResults = const []);
      return;
    }
    final hits = await boot.chatRepository.searchMessages(query);
    if (mounted) setState(() => _searchResults = hits);
  }

  @override
  Widget build(BuildContext context) {
    final roomsAsync = ref.watch(roomsStreamProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Chats')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/create-room'),
        icon: const Icon(Icons.add_rounded),
        label: const Text('New Room'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
            child: TextField(
              onChanged: _runSearch,
              decoration: const InputDecoration(
                hintText: 'Search local encrypted messages...',
                prefixIcon: Icon(Icons.search_rounded),
              ),
            ),
          ),
          Expanded(
            child: _searchQuery.trim().isNotEmpty
                ? ListView.builder(
                    itemCount: _searchResults.length,
                    itemBuilder: (_, i) {
                      final m = _searchResults[i];
                      return ListTile(
                        title: Text(m.senderName),
                        subtitle: Text(m.body, maxLines: 2),
                        onTap: () => context.push('/chat/${m.roomId}?name=Chat'),
                      );
                    },
                  )
                : roomsAsync.when(
                    loading: () => const SkeletonLoader(),
                    error: (e, _) => Center(child: Text('Error: $e')),
                    data: (rooms) => ListView.builder(
                      itemCount: rooms.length,
                      itemBuilder: (context, i) {
                        final room = rooms[i];
                        return ListTile(
                          leading: CircleAvatar(
                            child: Icon(
                              room.type == RoomType.publicLobby
                                  ? Icons.public_rounded
                                  : room.type == RoomType.privateRoom
                                      ? Icons.lock_rounded
                                      : Icons.person_rounded,
                            ),
                          ),
                          title: Text(room.name),
                          subtitle: Text(
                            room.defaultTtlSeconds > 0
                                ? 'Disappearing (${room.defaultTtlSeconds}s)'
                                : 'End-to-end encrypted',
                          ),
                          trailing: room.unreadCount > 0
                              ? Badge.count(count: room.unreadCount)
                              : null,
                          onTap: () => context.push(
                            '/chat/${room.roomId}?name=${Uri.encodeComponent(room.name)}',
                          ),
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
