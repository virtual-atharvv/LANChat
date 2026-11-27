import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqlcipher_flutter_libs/sqlcipher_flutter_libs.dart';
import 'package:sqlite3/open.dart';
import 'package:lanchat/data/db/tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    PeersTable,
    RoomsTable,
    MessagesTable,
    ReactionsTable,
    FileTransfersTable,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  /// Opens an encrypted SQLCipher database using [hexEncryptionKey].
  static Future<AppDatabase> openEncrypted({
    required String hexEncryptionKey,
    String dbFileName = 'lanchat_encrypted.db',
  }) async {
    if (Platform.isAndroid) {
      open.overrideFor(OperatingSystem.android, openCipherOnAndroid);
    }
    final dir = await getApplicationSupportDirectory();
    final file = File(p.join(dir.path, dbFileName));

    final executor = NativeDatabase.createInBackground(
      file,
      setup: (db) {
        db.execute("PRAGMA key = \"x'$hexEncryptionKey'\";");
        db.execute('PRAGMA cipher_page_size = 4096;');
        db.execute('PRAGMA foreign_keys = ON;');
      },
    );
    return AppDatabase(executor);
  }

  /// Opens an in-memory database for unit/integration tests.
  factory AppDatabase.inMemory() => AppDatabase(NativeDatabase.memory());

  @override
  int get schemaVersion => 1;

  // --- Peers ---
  Future<void> upsertPeer(PeersTableCompanion peer) =>
      into(peersTable).insertOnConflictUpdate(peer);

  Future<PeersTableData?> getPeer(String peerId) =>
      (select(peersTable)..where((t) => t.peerId.equals(peerId)))
          .getSingleOrNull();

  // --- Rooms ---
  Stream<List<RoomsTableData>> watchAllRooms() =>
      (select(roomsTable)..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
          .watch();

  Future<RoomsTableData?> getRoom(String roomId) =>
      (select(roomsTable)..where((t) => t.roomId.equals(roomId)))
          .getSingleOrNull();

  Future<void> upsertRoom(RoomsTableCompanion room) =>
      into(roomsTable).insertOnConflictUpdate(room);

  Future<void> incrementUnread(String roomId) async {
    await customStatement(
      'UPDATE rooms_table SET unread_count = unread_count + 1 WHERE room_id = ?',
      [roomId],
    );
  }

  Future<void> resetUnread(String roomId) =>
      (update(roomsTable)..where((t) => t.roomId.equals(roomId)))
          .write(const RoomsTableCompanion(unreadCount: Value(0)));

  // --- Messages ---
  Stream<List<MessagesTableData>> watchRoomMessages(String roomId) =>
      (select(messagesTable)
            ..where((t) => t.roomId.equals(roomId))
            ..orderBy([
              (t) => OrderingTerm.asc(t.lamportTs),
              (t) => OrderingTerm.asc(t.senderId),
              (t) => OrderingTerm.asc(t.messageId),
            ]))
          .watch();

  Future<List<MessagesTableData>> getRoomMessages(String roomId) =>
      (select(messagesTable)
            ..where((t) => t.roomId.equals(roomId))
            ..orderBy([
              (t) => OrderingTerm.asc(t.lamportTs),
              (t) => OrderingTerm.asc(t.senderId),
              (t) => OrderingTerm.asc(t.messageId),
            ]))
          .get();

  /// Idempotent insert: ignores duplicate [messageId] deliveries.
  Future<void> insertMessageIdempotent(MessagesTableCompanion msg) =>
      into(messagesTable).insert(msg, mode: InsertMode.insertOrIgnore);

  Future<void> updateDeliveryState(String messageId, int state) =>
      (update(messagesTable)..where((t) => t.messageId.equals(messageId)))
          .write(MessagesTableCompanion(deliveryState: Value(state)));

  Future<void> markRoomReadUpTo(String roomId, int lamportTs) =>
      (update(messagesTable)
            ..where((t) =>
                t.roomId.equals(roomId) &
                t.lamportTs.isSmallerOrEqualValue(lamportTs) &
                t.deliveryState.isSmallerThanValue(3)))
          .write(const MessagesTableCompanion(deliveryState: Value(3)));

  Future<List<MessagesTableData>> getQueuedMessages() =>
      (select(messagesTable)
            ..where((t) => t.deliveryState.equals(0))
            ..orderBy([(t) => OrderingTerm.asc(t.lamportTs)]))
          .get();

  Future<void> editMessageBody(
    String messageId,
    String newBody,
    DateTime editedAt,
  ) =>
      (update(messagesTable)..where((t) => t.messageId.equals(messageId)))
          .write(
        MessagesTableCompanion(
          body: Value(newBody),
          editedAt: Value(editedAt),
        ),
      );

  Future<void> softDeleteMessage(String messageId) =>
      (update(messagesTable)..where((t) => t.messageId.equals(messageId)))
          .write(
        const MessagesTableCompanion(
          body: Value('[Message deleted]'),
          isDeleted: Value(true),
        ),
      );

  Future<void> setMessagePinned(String messageId, bool pinned) =>
      (update(messagesTable)..where((t) => t.messageId.equals(messageId)))
          .write(MessagesTableCompanion(isPinned: Value(pinned)));

  Future<List<MessagesTableData>> searchMessages(
    String query, {
    String? roomId,
  }) {
    final pattern = '%$query%';
    final q = select(messagesTable)
      ..where((t) => t.body.like(pattern) & t.isDeleted.equals(false));
    if (roomId != null) {
      q.where((t) => t.roomId.equals(roomId));
    }
    q.orderBy([(t) => OrderingTerm.desc(t.sentAt)]);
    return q.get();
  }

  Future<int> purgeExpiredMessages(DateTime now) =>
      (delete(messagesTable)
            ..where((t) =>
                t.expiresAt.isNotNull() & t.expiresAt.isSmallerThanValue(now)))
          .go();

  // --- Reactions ---
  Future<void> upsertReaction(ReactionsTableCompanion reaction) =>
      into(reactionsTable).insertOnConflictUpdate(reaction);

  Future<List<ReactionsTableData>> getReactionsForRoom(String roomId) async {
    final query = select(reactionsTable).join([
      innerJoin(
        messagesTable,
        messagesTable.messageId.equalsExp(reactionsTable.messageId),
      ),
    ])
      ..where(messagesTable.roomId.equals(roomId));
    final rows = await query.get();
    return rows.map((r) => r.readTable(reactionsTable)).toList();
  }

  // --- File Transfers ---
  Future<void> upsertFileTransfer(FileTransfersTableCompanion transfer) =>
      into(fileTransfersTable).insertOnConflictUpdate(transfer);

  Future<FileTransfersTableData?> getFileTransfer(String fileId) =>
      (select(fileTransfersTable)..where((t) => t.fileId.equals(fileId)))
          .getSingleOrNull();
}
