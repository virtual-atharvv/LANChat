enum DeliveryState {
  queued,
  sent,
  delivered,
  read,
}

enum ChatMessageType {
  text,
  file,
  image,
  voiceNote,
}

/// Immutable chat message with Lamport ordering, reactions, and TTL support.
final class ChatMessage {
  const ChatMessage({
    required this.messageId,
    required this.roomId,
    required this.senderId,
    required this.senderName,
    required this.body,
    required this.lamportTs,
    required this.sentAt,
    required this.deliveryState,
    this.type = ChatMessageType.text,
    this.replyToMessageId,
    this.editedAt,
    this.isDeleted = false,
    this.isPinned = false,
    this.ttlSeconds = 0,
    this.expiresAt,
    this.reactions = const {},
    this.fileId,
  });

  final String messageId; // 26-char ULID
  final String roomId;
  final String senderId;
  final String senderName;
  final String body;
  final int lamportTs;
  final DateTime sentAt;
  final DeliveryState deliveryState;
  final ChatMessageType type;
  final String? replyToMessageId;
  final DateTime? editedAt;
  final bool isDeleted;
  final bool isPinned;
  final int ttlSeconds;
  final DateTime? expiresAt;
  final Map<String, List<String>> reactions; // emoji -> list of senderIds
  final String? fileId;

  ChatMessage copyWith({
    String? body,
    DeliveryState? deliveryState,
    DateTime? editedAt,
    bool? isDeleted,
    bool? isPinned,
    Map<String, List<String>>? reactions,
    String? fileId,
  }) {
    return ChatMessage(
      messageId: messageId,
      roomId: roomId,
      senderId: senderId,
      senderName: senderName,
      body: body ?? this.body,
      lamportTs: lamportTs,
      sentAt: sentAt,
      deliveryState: deliveryState ?? this.deliveryState,
      type: type,
      replyToMessageId: replyToMessageId,
      editedAt: editedAt ?? this.editedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      isPinned: isPinned ?? this.isPinned,
      ttlSeconds: ttlSeconds,
      expiresAt: expiresAt,
      reactions: reactions ?? this.reactions,
      fileId: fileId ?? this.fileId,
    );
  }
}
