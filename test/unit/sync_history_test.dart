import 'package:flutter_test/flutter_test.dart';
import 'package:lanchat/domain/entities/message.dart';
import 'package:lanchat/domain/usecases/sync_history.dart';

void main() {
  const sync = SyncHistoryUseCase();

  ChatMessage makeMsg(String id, String sender, int lamport) => ChatMessage(
        messageId: id,
        roomId: 'lobby',
        senderId: sender,
        senderName: sender,
        body: 'msg-$id',
        lamportTs: lamport,
        sentAt: DateTime(2026, 1, 1),
        deliveryState: DeliveryState.delivered,
      );

  group('SyncHistoryUseCase', () {
    test('computes per-sender cursors and diffs missing messages', () {
      final all = [
        makeMsg('01A', 'alice', 1),
        makeMsg('01B', 'alice', 5),
        makeMsg('01C', 'bob', 3),
        makeMsg('01D', 'bob', 7),
      ];

      final cursors = sync.computeHighWaterCursors(all);
      expect(cursors, {'alice': 5, 'bob': 7});

      final missing = sync.diffMissingMessages(
        allMessages: all,
        remoteCursors: {'alice': 2, 'bob': 3},
      );
      expect(missing.map((m) => m.messageId).toList(), ['01B', '01D']);
    });
  });
}
