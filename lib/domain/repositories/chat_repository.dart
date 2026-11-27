import 'package:lanchat/domain/entities/message.dart';
import 'package:lanchat/domain/entities/room.dart';

/// Abstract contract for encrypted local persistence, messaging, and sync.
abstract interface class ChatRepository {
  Stream<List<Room>> watchRooms();
  Stream<List<ChatMessage>> watchMessages(String roomId);
  Stream<Set<String>> watchTypingPeers(String roomId);

  Future<Room> ensurePublicLobby(String localPeerId);
  Future<Room> createRoom({
    required String name,
    required RoomType type,
    required String hostPeerId,
    int defaultTtlSeconds = 0,
    String? passphrase,
  });
  Future<void> updateRoomTtl(String roomId, int ttlSeconds);

  Future<ChatMessage> sendTextMessage({
    required String roomId,
    required String text,
    String? replyToMessageId,
  });
  Future<void> sendReaction({
    required String roomId,
    required String targetMessageId,
    required String emoji,
  });
  Future<void> editMessage({
    required String roomId,
    required String targetMessageId,
    required String newText,
  });
  Future<void> deleteMessage({
    required String roomId,
    required String targetMessageId,
  });
  Future<void> togglePinMessage({
    required String roomId,
    required String targetMessageId,
    required bool pinned,
  });
  Future<void> sendTyping({required String roomId, required bool isTyping});
  Future<void> markRoomRead(String roomId);
  Future<List<ChatMessage>> searchMessages(String query, {String? roomId});
  Future<void> requestRoomSync(String roomId, {String? targetPeerId});
  Future<int> purgeExpiredMessages();
  Future<void> dispose();
}
