import 'package:drift/drift.dart';

class PeersTable extends Table {
  TextColumn get peerId => text()();
  TextColumn get displayName => text()();
  IntColumn get avatarColor => integer()();
  BlobColumn get ed25519PublicKey => blob()();
  TextColumn get fingerprint => text()();
  IntColumn get trustStatus => integer().withDefault(const Constant(0))();
  DateTimeColumn get lastSeenAt => dateTime()();

  @override
  Set<Column> get primaryKey => {peerId};
}

class RoomsTable extends Table {
  TextColumn get roomId => text()();
  TextColumn get name => text()();
  IntColumn get roomType => integer()();
  BoolColumn get isHost => boolean().withDefault(const Constant(false))();
  TextColumn get hostPeerId => text()();
  IntColumn get defaultTtlSeconds => integer().withDefault(const Constant(0))();
  BoolColumn get isPassphraseProtected =>
      boolean().withDefault(const Constant(false))();
  IntColumn get unreadCount => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {roomId};
}

class MessagesTable extends Table {
  TextColumn get messageId => text()();
  TextColumn get roomId =>
      text().references(RoomsTable, #roomId, onDelete: KeyAction.cascade)();
  TextColumn get senderId => text()();
  TextColumn get senderName => text()();
  TextColumn get body => text()();
  IntColumn get messageType => integer().withDefault(const Constant(0))();
  IntColumn get lamportTs => integer()();
  DateTimeColumn get sentAt => dateTime()();
  IntColumn get deliveryState => integer().withDefault(const Constant(0))();
  TextColumn get replyToMessageId => text().nullable()();
  DateTimeColumn get editedAt => dateTime().nullable()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  BoolColumn get isPinned => boolean().withDefault(const Constant(false))();
  IntColumn get ttlSeconds => integer().withDefault(const Constant(0))();
  DateTimeColumn get expiresAt => dateTime().nullable()();
  TextColumn get fileId => text().nullable()();

  @override
  Set<Column> get primaryKey => {messageId};
}

class ReactionsTable extends Table {
  TextColumn get messageId => text()
      .references(MessagesTable, #messageId, onDelete: KeyAction.cascade)();
  TextColumn get senderId => text()();
  TextColumn get emoji => text()();

  @override
  Set<Column> get primaryKey => {messageId, senderId, emoji};
}

class FileTransfersTable extends Table {
  TextColumn get fileId => text()();
  TextColumn get roomId =>
      text().references(RoomsTable, #roomId, onDelete: KeyAction.cascade)();
  TextColumn get senderId => text()();
  TextColumn get fileName => text()();
  TextColumn get mimeType => text()();
  IntColumn get totalBytes => integer()();
  IntColumn get chunkSize => integer()();
  IntColumn get totalChunks => integer()();
  IntColumn get completedChunks => integer().withDefault(const Constant(0))();
  BlobColumn get sha256Digest => blob()();
  TextColumn get localPath => text().nullable()();
  IntColumn get status => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {fileId};
}
