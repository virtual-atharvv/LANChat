import 'dart:async';
import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:fixnum/fixnum.dart';
import 'package:lanchat/core/constants/app_constants.dart';
import 'package:lanchat/core/utils/lamport_clock.dart';
import 'package:lanchat/core/utils/logger.dart';
import 'package:lanchat/core/utils/ulid.dart';
import 'package:lanchat/data/db/app_database.dart';
import 'package:lanchat/data/protocol/lanchat_pb.dart';
import 'package:lanchat/data/transport/mesh_transport.dart';
import 'package:lanchat/domain/entities/message.dart';
import 'package:lanchat/domain/entities/room.dart';
import 'package:lanchat/domain/repositories/chat_repository.dart';
import 'package:lanchat/domain/usecases/sync_history.dart';

/// Encryption/decryption hook implemented by Phase 4 Security Engine.
abstract interface class RoomPayloadCipher {
  Future<({Uint8List nonce, Uint8List ciphertext})> encrypt({
    required String roomId,
    required String messageId,
    required Uint8List plaintext,
  });

  Future<Uint8List> decrypt({
    required String roomId,
    required String senderId,
    required String messageId,
    required Uint8List nonce,
    required Uint8List ciphertext,
  });

  Future<Uint8List> signFrameDigest(LanFrame frame);
}

final class ChatRepositoryImpl implements ChatRepository {
  ChatRepositoryImpl({
    required AppDatabase db,
    required MeshTransport transport,
    required RoomPayloadCipher cipher,
    required String localPeerId,
    required String localDisplayName,
    LamportClock? clock,
    SyncHistoryUseCase syncHistory = const SyncHistoryUseCase(),
  })  : _db = db,
        _transport = transport,
        _cipher = cipher,
        _localPeerId = localPeerId,
        _localDisplayName = localDisplayName,
        _clock = clock ?? LamportClock(),
        _syncHistory = syncHistory {
    _inboundSub = _transport.inboundFrames.listen(_handleInboundFrame);
    _ttlTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      purgeExpiredMessages();
    });
    _queueFlushTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      _flushOfflineQueue();
    });
  }

  final AppDatabase _db;
  final MeshTransport _transport;
  final RoomPayloadCipher _cipher;
  final String _localPeerId;
  final String _localDisplayName;
  final LamportClock _clock;
  final SyncHistoryUseCase _syncHistory;

  StreamSubscription<LanFrame>? _inboundSub;
  Timer? _ttlTimer;
  Timer? _queueFlushTimer;

  final Map<String, Set<String>> _typingPeers = {};
  final Map<String, StreamController<Set<String>>> _typingControllers = {};

  @override
  Stream<List<Room>> watchRooms() {
    return _db.watchAllRooms().map(
          (rows) => rows
              .map(
                (r) => Room(
                  roomId: r.roomId,
                  name: r.name,
                  type: RoomType.values[r.roomType],
                  isHost: r.isHost,
                  hostPeerId: r.hostPeerId,
                  defaultTtlSeconds: r.defaultTtlSeconds,
                  isPassphraseProtected: r.isPassphraseProtected,
                  unreadCount: r.unreadCount,
                  createdAt: r.createdAt,
                ),
              )
              .toList(growable: false),
        );
  }

  @override
  Stream<List<ChatMessage>> watchMessages(String roomId) {
    return _db.watchRoomMessages(roomId).asyncMap((rows) async {
      final reactions = await _db.getReactionsForRoom(roomId);
      final reactionMap = <String, Map<String, List<String>>>{};
      for (final rx in reactions) {
        final byEmoji = reactionMap.putIfAbsent(rx.messageId, () => {});
        byEmoji.putIfAbsent(rx.emoji, () => []).add(rx.senderId);
      }

      return rows
          .map(
            (m) => _mapMessage(m, reactionMap[m.messageId] ?? const {}),
          )
          .toList(growable: false);
    });
  }

  @override
  Stream<Set<String>> watchTypingPeers(String roomId) {
    return _typingControllers
        .putIfAbsent(roomId, () => StreamController<Set<String>>.broadcast())
        .stream;
  }

  @override
  Future<Room> ensurePublicLobby(String localPeerId) async {
    final existing = await _db.getRoom(AppConstants.publicLobbyRoomId);
    if (existing != null) {
      return Room(
        roomId: existing.roomId,
        name: existing.name,
        type: RoomType.publicLobby,
        isHost: existing.isHost,
        hostPeerId: existing.hostPeerId,
        defaultTtlSeconds: existing.defaultTtlSeconds,
        createdAt: existing.createdAt,
      );
    }
    final now = DateTime.now();
    await _db.upsertRoom(
      RoomsTableCompanion.insert(
        roomId: AppConstants.publicLobbyRoomId,
        name: AppConstants.publicLobbyName,
        roomType: RoomType.publicLobby.index,
        hostPeerId: localPeerId,
        createdAt: now,
      ),
    );
    return Room(
      roomId: AppConstants.publicLobbyRoomId,
      name: AppConstants.publicLobbyName,
      type: RoomType.publicLobby,
      isHost: false,
      hostPeerId: localPeerId,
      defaultTtlSeconds: 0,
      createdAt: now,
    );
  }

  @override
  Future<Room> createRoom({
    required String name,
    required RoomType type,
    required String hostPeerId,
    int defaultTtlSeconds = 0,
    String? passphrase,
  }) async {
    final roomId = UlidGenerator.next();
    final now = DateTime.now();
    final isProtected = passphrase != null && passphrase.isNotEmpty;
    await _db.upsertRoom(
      RoomsTableCompanion.insert(
        roomId: roomId,
        name: name,
        roomType: type.index,
        isHost: Value(hostPeerId == _localPeerId),
        hostPeerId: hostPeerId,
        defaultTtlSeconds: Value(defaultTtlSeconds),
        isPassphraseProtected: Value(isProtected),
        createdAt: now,
      ),
    );
    return Room(
      roomId: roomId,
      name: name,
      type: type,
      isHost: hostPeerId == _localPeerId,
      hostPeerId: hostPeerId,
      defaultTtlSeconds: defaultTtlSeconds,
      isPassphraseProtected: isProtected,
      createdAt: now,
    );
  }

  @override
  Future<void> updateRoomTtl(String roomId, int ttlSeconds) async {
    final existing = await _db.getRoom(roomId);
    if (existing == null) return;
    await _db.upsertRoom(
      RoomsTableCompanion(
        roomId: Value(roomId),
        name: Value(existing.name),
        roomType: Value(existing.roomType),
        hostPeerId: Value(existing.hostPeerId),
        defaultTtlSeconds: Value(ttlSeconds),
        createdAt: Value(existing.createdAt),
      ),
    );
  }

  @override
  Future<ChatMessage> sendTextMessage({
    required String roomId,
    required String text,
    String? replyToMessageId,
  }) async {
    final room = await _db.getRoom(roomId);
    final ttl = room?.defaultTtlSeconds ?? 0;
    final messageId = UlidGenerator.next();
    final lamport = _clock.tick();
    final now = DateTime.now();
    final expiresAt = ttl > 0 ? now.add(Duration(seconds: ttl)) : null;

    await _db.insertMessageIdempotent(
      MessagesTableCompanion.insert(
        messageId: messageId,
        roomId: roomId,
        senderId: _localPeerId,
        senderName: _localDisplayName,
        body: text,
        lamportTs: lamport,
        sentAt: now,
        deliveryState: Value(DeliveryState.queued.index),
        replyToMessageId: Value(replyToMessageId),
        ttlSeconds: Value(ttl),
        expiresAt: Value(expiresAt),
      ),
    );

    await _dispatchMessageFrame(
      messageId: messageId,
      roomId: roomId,
      kind: MessageKind.text,
      plaintextJson: jsonEncode({
        'text': text,
        'senderName': _localDisplayName,
        if (replyToMessageId != null) 'replyTo': replyToMessageId,
      }),
      lamportTs: lamport,
      sentAtMs: now.millisecondsSinceEpoch,
      ttlSeconds: ttl,
      targetMessageId: replyToMessageId ?? '',
    );

    return ChatMessage(
      messageId: messageId,
      roomId: roomId,
      senderId: _localPeerId,
      senderName: _localDisplayName,
      body: text,
      lamportTs: lamport,
      sentAt: now,
      deliveryState: DeliveryState.sent,
      replyToMessageId: replyToMessageId,
      ttlSeconds: ttl,
      expiresAt: expiresAt,
    );
  }

  @override
  Future<void> sendReaction({
    required String roomId,
    required String targetMessageId,
    required String emoji,
  }) async {
    await _db.upsertReaction(
      ReactionsTableCompanion.insert(
        messageId: targetMessageId,
        senderId: _localPeerId,
        emoji: emoji,
      ),
    );
    await _dispatchMessageFrame(
      messageId: UlidGenerator.next(),
      roomId: roomId,
      kind: MessageKind.reaction,
      plaintextJson: jsonEncode({'emoji': emoji}),
      lamportTs: _clock.tick(),
      sentAtMs: DateTime.now().millisecondsSinceEpoch,
      targetMessageId: targetMessageId,
    );
  }

  @override
  Future<void> editMessage({
    required String roomId,
    required String targetMessageId,
    required String newText,
  }) async {
    final now = DateTime.now();
    await _db.editMessageBody(targetMessageId, newText, now);
    await _dispatchMessageFrame(
      messageId: UlidGenerator.next(),
      roomId: roomId,
      kind: MessageKind.edit,
      plaintextJson: jsonEncode({'text': newText}),
      lamportTs: _clock.tick(),
      sentAtMs: now.millisecondsSinceEpoch,
      targetMessageId: targetMessageId,
    );
  }

  @override
  Future<void> deleteMessage({
    required String roomId,
    required String targetMessageId,
  }) async {
    await _db.softDeleteMessage(targetMessageId);
    await _dispatchMessageFrame(
      messageId: UlidGenerator.next(),
      roomId: roomId,
      kind: MessageKind.delete,
      plaintextJson: '{}',
      lamportTs: _clock.tick(),
      sentAtMs: DateTime.now().millisecondsSinceEpoch,
      targetMessageId: targetMessageId,
    );
  }

  @override
  Future<void> togglePinMessage({
    required String roomId,
    required String targetMessageId,
    required bool pinned,
  }) async {
    await _db.setMessagePinned(targetMessageId, pinned);
    await _dispatchMessageFrame(
      messageId: UlidGenerator.next(),
      roomId: roomId,
      kind: MessageKind.pin,
      plaintextJson: jsonEncode({'pinned': pinned}),
      lamportTs: _clock.tick(),
      sentAtMs: DateTime.now().millisecondsSinceEpoch,
      targetMessageId: targetMessageId,
    );
  }

  @override
  Future<void> sendTyping({
    required String roomId,
    required bool isTyping,
  }) async {
    final typing = TypingPayload()
      ..roomId = roomId
      ..isTyping = isTyping;
    final frame = LanFrame()
      ..protocolVersion = AppConstants.protocolVersion
      ..type = FrameType.typing
      ..senderId = _localPeerId
      ..lamportClock = Int64(_clock.current)
      ..payload = typing.writeToBuffer();
    frame.signature = await _cipher.signFrameDigest(frame);
    _transport.sendFrame(frame);
  }

  @override
  Future<void> markRoomRead(String roomId) async {
    await _db.resetUnread(roomId);
    final messages = await _db.getRoomMessages(roomId);
    if (messages.isEmpty) return;
    final last = messages.last;

    final read = ReadPayload()
      ..roomId = roomId
      ..upToMessageId = last.messageId
      ..upToLamport = Int64(last.lamportTs);
    final frame = LanFrame()
      ..protocolVersion = AppConstants.protocolVersion
      ..type = FrameType.read
      ..senderId = _localPeerId
      ..lamportClock = Int64(_clock.current)
      ..payload = read.writeToBuffer();
    frame.signature = await _cipher.signFrameDigest(frame);
    _transport.sendFrame(frame);
  }

  @override
  Future<List<ChatMessage>> searchMessages(String query, {String? roomId}) async {
    if (query.trim().isEmpty) return const [];
    final rows = await _db.searchMessages(query.trim(), roomId: roomId);
    return rows.map((r) => _mapMessage(r, const {})).toList(growable: false);
  }

  @override
  Future<void> requestRoomSync(String roomId, {String? targetPeerId}) async {
    final rows = await _db.getRoomMessages(roomId);
    final mapped = rows.map((r) => _mapMessage(r, const {}));
    final cursors = _syncHistory.computeHighWaterCursors(mapped);

    final req = SyncReqPayload()..roomId = roomId;
    for (final entry in cursors.entries) {
      req.cursors.add(
        SyncCursor()
          ..senderId = entry.key
          ..maxLamport = Int64(entry.value),
      );
    }

    final frame = LanFrame()
      ..protocolVersion = AppConstants.protocolVersion
      ..type = FrameType.syncReq
      ..senderId = _localPeerId
      ..lamportClock = Int64(_clock.current)
      ..payload = req.writeToBuffer();
    frame.signature = await _cipher.signFrameDigest(frame);
    _transport.sendFrame(frame, targetPeerId: targetPeerId);
  }

  @override
  Future<int> purgeExpiredMessages() => _db.purgeExpiredMessages(DateTime.now());

  Future<void> _dispatchMessageFrame({
    required String messageId,
    required String roomId,
    required MessageKind kind,
    required String plaintextJson,
    required int lamportTs,
    required int sentAtMs,
    int ttlSeconds = 0,
    String targetMessageId = '',
  }) async {
    final encrypted = await _cipher.encrypt(
      roomId: roomId,
      messageId: messageId,
      plaintext: Uint8List.fromList(utf8.encode(plaintextJson)),
    );

    final msg = MsgPayload()
      ..messageId = messageId
      ..roomId = roomId
      ..kind = kind
      ..targetMessageId = targetMessageId
      ..nonce = encrypted.nonce
      ..ciphertext = encrypted.ciphertext
      ..ttlSeconds = ttlSeconds
      ..sentAtMs = Int64(sentAtMs);

    final frame = LanFrame()
      ..protocolVersion = AppConstants.protocolVersion
      ..type = FrameType.msg
      ..senderId = _localPeerId
      ..lamportClock = Int64(lamportTs)
      ..payload = msg.writeToBuffer();
    frame.signature = await _cipher.signFrameDigest(frame);

    if (_transport.connectedPeerIds.isNotEmpty) {
      _transport.sendFrame(frame);
      if (kind == MessageKind.text) {
        await _db.updateDeliveryState(messageId, DeliveryState.sent.index);
      }
    }
  }

  Future<void> _flushOfflineQueue() async {
    if (_transport.connectedPeerIds.isEmpty) return;
    final queued = await _db.getQueuedMessages();
    for (final row in queued) {
      await _dispatchMessageFrame(
        messageId: row.messageId,
        roomId: row.roomId,
        kind: MessageKind.text,
        plaintextJson: jsonEncode({
          'text': row.body,
          'senderName': row.senderName,
          if (row.replyToMessageId != null) 'replyTo': row.replyToMessageId,
        }),
        lamportTs: row.lamportTs,
        sentAtMs: row.sentAt.millisecondsSinceEpoch,
        ttlSeconds: row.ttlSeconds,
        targetMessageId: row.replyToMessageId ?? '',
      );
    }
  }

  Future<void> _handleInboundFrame(LanFrame frame) async {
    _clock.witness(frame.lamportClock.toInt());
    switch (frame.type) {
      case FrameType.msg:
        final payload = MsgPayload.fromBuffer(frame.payload);
        await _processMsgPayload(frame.senderId, frame.lamportClock.toInt(), payload);
        break;
      case FrameType.ack:
        final ack = AckPayload.fromBuffer(frame.payload);
        await _db.updateDeliveryState(ack.messageId, DeliveryState.delivered.index);
        break;
      case FrameType.read:
        final read = ReadPayload.fromBuffer(frame.payload);
        await _db.markRoomReadUpTo(read.roomId, read.upToLamport.toInt());
        break;
      case FrameType.typing:
        final typing = TypingPayload.fromBuffer(frame.payload);
        final set = _typingPeers.putIfAbsent(typing.roomId, () => <String>{});
        if (typing.isTyping) {
          set.add(frame.senderId);
        } else {
          set.remove(frame.senderId);
        }
        _typingControllers[typing.roomId]?.add(Set.unmodifiable(set));
        break;
      case FrameType.syncReq:
        await _handleSyncReq(frame.senderId, SyncReqPayload.fromBuffer(frame.payload));
        break;
      case FrameType.syncRes:
        final res = SyncResPayload.fromBuffer(frame.payload);
        for (final msg in res.messages) {
          await _processMsgPayload(frame.senderId, frame.lamportClock.toInt(), msg);
        }
        break;
      default:
        break;
    }
  }

  Future<void> _processMsgPayload(
    String senderId,
    int lamportTs,
    MsgPayload msg,
  ) async {
    try {
      final plainBytes = await _cipher.decrypt(
        roomId: msg.roomId,
        senderId: senderId,
        messageId: msg.messageId,
        nonce: Uint8List.fromList(msg.nonce),
        ciphertext: Uint8List.fromList(msg.ciphertext),
      );
      final data = jsonDecode(utf8.decode(plainBytes)) as Map<String, dynamic>;

      if (msg.kind == MessageKind.text) {
        final sentAt = DateTime.fromMillisecondsSinceEpoch(msg.sentAtMs.toInt());
        final expiresAt = msg.ttlSeconds > 0
            ? sentAt.add(Duration(seconds: msg.ttlSeconds))
            : null;
        await _db.insertMessageIdempotent(
          MessagesTableCompanion.insert(
            messageId: msg.messageId,
            roomId: msg.roomId,
            senderId: senderId,
            senderName: (data['senderName'] as String?) ?? 'Peer',
            body: (data['text'] as String?) ?? '',
            lamportTs: lamportTs,
            sentAt: sentAt,
            deliveryState: Value(DeliveryState.delivered.index),
            replyToMessageId: Value(data['replyTo'] as String?),
            ttlSeconds: Value(msg.ttlSeconds),
            expiresAt: Value(expiresAt),
          ),
        );
        await _db.incrementUnread(msg.roomId);

        final ack = AckPayload()
          ..messageId = msg.messageId
          ..roomId = msg.roomId;
        final ackFrame = LanFrame()
          ..protocolVersion = AppConstants.protocolVersion
          ..type = FrameType.ack
          ..senderId = _localPeerId
          ..lamportClock = Int64(_clock.current)
          ..payload = ack.writeToBuffer();
        ackFrame.signature = await _cipher.signFrameDigest(ackFrame);
        _transport.sendFrame(ackFrame, targetPeerId: senderId);
      } else if (msg.kind == MessageKind.reaction) {
        await _db.upsertReaction(
          ReactionsTableCompanion.insert(
            messageId: msg.targetMessageId,
            senderId: senderId,
            emoji: (data['emoji'] as String?) ?? '👍',
          ),
        );
      } else if (msg.kind == MessageKind.edit) {
        await _db.editMessageBody(
          msg.targetMessageId,
          (data['text'] as String?) ?? '',
          DateTime.fromMillisecondsSinceEpoch(msg.sentAtMs.toInt()),
        );
      } else if (msg.kind == MessageKind.delete) {
        await _db.softDeleteMessage(msg.targetMessageId);
      } else if (msg.kind == MessageKind.pin) {
        await _db.setMessagePinned(
          msg.targetMessageId,
          (data['pinned'] as bool?) ?? false,
        );
      }
    } catch (e) {
      AppLogger.warn('ChatRepo', 'Dropped undecryptable/invalid MSG', e);
    }
  }

  Future<void> _handleSyncReq(String requesterId, SyncReqPayload req) async {
    final rows = await _db.getRoomMessages(req.roomId);
    final mapped = rows.map((r) => _mapMessage(r, const {}));
    final remoteCursors = <String, int>{
      for (final c in req.cursors) c.senderId: c.maxLamport.toInt(),
    };
    final missing = _syncHistory.diffMissingMessages(
      allMessages: mapped,
      remoteCursors: remoteCursors,
    );
    if (missing.isEmpty) return;

    final res = SyncResPayload()
      ..roomId = req.roomId
      ..hasMore = false;

    for (final m in missing) {
      final enc = await _cipher.encrypt(
        roomId: m.roomId,
        messageId: m.messageId,
        plaintext: Uint8List.fromList(
          utf8.encode(jsonEncode({'text': m.body, 'senderName': m.senderName})),
        ),
      );
      res.messages.add(
        MsgPayload()
          ..messageId = m.messageId
          ..roomId = m.roomId
          ..kind = MessageKind.text
          ..nonce = enc.nonce
          ..ciphertext = enc.ciphertext
          ..ttlSeconds = m.ttlSeconds
          ..sentAtMs = Int64(m.sentAt.millisecondsSinceEpoch),
      );
    }

    final frame = LanFrame()
      ..protocolVersion = AppConstants.protocolVersion
      ..type = FrameType.syncRes
      ..senderId = _localPeerId
      ..lamportClock = Int64(_clock.current)
      ..payload = res.writeToBuffer();
    frame.signature = await _cipher.signFrameDigest(frame);
    _transport.sendFrame(frame, targetPeerId: requesterId);
  }

  ChatMessage _mapMessage(
    MessagesTableData m,
    Map<String, List<String>> reactions,
  ) {
    return ChatMessage(
      messageId: m.messageId,
      roomId: m.roomId,
      senderId: m.senderId,
      senderName: m.senderName,
      body: m.body,
      lamportTs: m.lamportTs,
      sentAt: m.sentAt,
      deliveryState: DeliveryState.values[m.deliveryState],
      type: ChatMessageType.values[m.messageType],
      replyToMessageId: m.replyToMessageId,
      editedAt: m.editedAt,
      isDeleted: m.isDeleted,
      isPinned: m.isPinned,
      ttlSeconds: m.ttlSeconds,
      expiresAt: m.expiresAt,
      reactions: reactions,
      fileId: m.fileId,
    );
  }

  @override
  Future<void> dispose() async {
    _ttlTimer?.cancel();
    _queueFlushTimer?.cancel();
    await _inboundSub?.cancel();
    for (final c in _typingControllers.values) {
      await c.close();
    }
    _typingControllers.clear();
  }
}
