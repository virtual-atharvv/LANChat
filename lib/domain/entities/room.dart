enum RoomType {
  publicLobby,
  privateRoom,
  directMessage,
}

/// Immutable chat room or 1:1 DM thread.
final class Room {
  const Room({
    required this.roomId,
    required this.name,
    required this.type,
    required this.isHost,
    required this.hostPeerId,
    required this.defaultTtlSeconds,
    required this.createdAt,
    this.isPassphraseProtected = false,
    this.unreadCount = 0,
    this.lastMessagePreview,
    this.lastMessageAt,
  });

  final String roomId;
  final String name;
  final RoomType type;
  final bool isHost;
  final String hostPeerId;
  final int defaultTtlSeconds; // 0 = persistent
  final DateTime createdAt;
  final bool isPassphraseProtected;
  final int unreadCount;
  final String? lastMessagePreview;
  final DateTime? lastMessageAt;

  Room copyWith({
    String? name,
    bool? isHost,
    String? hostPeerId,
    int? defaultTtlSeconds,
    bool? isPassphraseProtected,
    int? unreadCount,
    String? lastMessagePreview,
    DateTime? lastMessageAt,
  }) {
    return Room(
      roomId: roomId,
      name: name ?? this.name,
      type: type,
      isHost: isHost ?? this.isHost,
      hostPeerId: hostPeerId ?? this.hostPeerId,
      defaultTtlSeconds: defaultTtlSeconds ?? this.defaultTtlSeconds,
      createdAt: createdAt,
      isPassphraseProtected:
          isPassphraseProtected ?? this.isPassphraseProtected,
      unreadCount: unreadCount ?? this.unreadCount,
      lastMessagePreview: lastMessagePreview ?? this.lastMessagePreview,
      lastMessageAt: lastMessageAt ?? this.lastMessageAt,
    );
  }
}
