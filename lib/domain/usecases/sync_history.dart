import 'package:lanchat/domain/entities/message.dart';

/// Pure gossip sync diffing logic: computes per-sender high-water Lamport
/// cursors and filters missing messages for a peer's [SyncReqPayload].
final class SyncHistoryUseCase {
  const SyncHistoryUseCase();

  /// Computes `{senderId: maxLamportTs}` across [localMessages].
  Map<String, int> computeHighWaterCursors(Iterable<ChatMessage> localMessages) {
    final cursors = <String, int>{};
    for (final msg in localMessages) {
      final current = cursors[msg.senderId] ?? 0;
      if (msg.lamportTs > current) {
        cursors[msg.senderId] = msg.lamportTs;
      }
    }
    return cursors;
  }

  /// Returns messages from [allMessages] that are newer than [remoteCursors]
  /// for each respective sender, sorted deterministically by
  /// `(lamportTs, senderId, messageId)`.
  List<ChatMessage> diffMissingMessages({
    required Iterable<ChatMessage> allMessages,
    required Map<String, int> remoteCursors,
    int limit = 200,
  }) {
    final missing = <ChatMessage>[];
    for (final msg in allMessages) {
      final remoteMax = remoteCursors[msg.senderId] ?? 0;
      if (msg.lamportTs > remoteMax) {
        missing.add(msg);
      }
    }
    missing.sort((a, b) {
      final cmp = a.lamportTs.compareTo(b.lamportTs);
      if (cmp != 0) return cmp;
      final senderCmp = a.senderId.compareTo(b.senderId);
      if (senderCmp != 0) return senderCmp;
      return a.messageId.compareTo(b.messageId);
    });
    if (missing.length > limit) {
      return missing.sublist(0, limit);
    }
    return missing;
  }
}
