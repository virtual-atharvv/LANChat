// Protobuf v1 wire-compatible message definitions matching protos/lanchat.proto.
import 'package:fixnum/fixnum.dart';
import 'package:protobuf/protobuf.dart';

class FrameType extends ProtobufEnum {
  static const FrameType unspecified = FrameType._(0, 'FRAME_TYPE_UNSPECIFIED');
  static const FrameType hello = FrameType._(1, 'HELLO');
  static const FrameType presence = FrameType._(2, 'PRESENCE');
  static const FrameType msg = FrameType._(3, 'MSG');
  static const FrameType ack = FrameType._(4, 'ACK');
  static const FrameType read = FrameType._(5, 'READ');
  static const FrameType typing = FrameType._(6, 'TYPING');
  static const FrameType fileOffer = FrameType._(7, 'FILE_OFFER');
  static const FrameType fileChunk = FrameType._(8, 'FILE_CHUNK');
  static const FrameType fileAck = FrameType._(9, 'FILE_ACK');
  static const FrameType syncReq = FrameType._(10, 'SYNC_REQ');
  static const FrameType syncRes = FrameType._(11, 'SYNC_RES');
  static const FrameType heartbeat = FrameType._(12, 'HEARTBEAT');

  static const List<FrameType> values = [
    unspecified,
    hello,
    presence,
    msg,
    ack,
    read,
    typing,
    fileOffer,
    fileChunk,
    fileAck,
    syncReq,
    syncRes,
    heartbeat,
  ];

  static final Map<int, FrameType> _byValue = ProtobufEnum.initByValue(values);
  static FrameType? valueOf(int value) => _byValue[value];

  const FrameType._(super.value, super.name);
}

class MessageKind extends ProtobufEnum {
  static const MessageKind text = MessageKind._(0, 'MESSAGE_KIND_TEXT');
  static const MessageKind reaction = MessageKind._(1, 'MESSAGE_KIND_REACTION');
  static const MessageKind edit = MessageKind._(2, 'MESSAGE_KIND_EDIT');
  static const MessageKind delete = MessageKind._(3, 'MESSAGE_KIND_DELETE');
  static const MessageKind pin = MessageKind._(4, 'MESSAGE_KIND_PIN');
  static const MessageKind senderKey = MessageKind._(5, 'MESSAGE_KIND_SENDER_KEY');

  static const List<MessageKind> values = [text, reaction, edit, delete, pin, senderKey];
  static final Map<int, MessageKind> _byValue = ProtobufEnum.initByValue(values);
  static MessageKind? valueOf(int value) => _byValue[value];

  const MessageKind._(super.value, super.name);
}

class LanFrame extends GeneratedMessage {
  static final BuilderInfo _i = BuilderInfo('LanFrame', package: const PackageName('lanchat.v1'))
    ..a<int>(1, 'protocolVersion', PbFieldType.OU3)
    ..e<FrameType>(2, 'type', PbFieldType.OE, defaultOrMaker: FrameType.unspecified, valueOf: FrameType.valueOf, enumValues: FrameType.values)
    ..aOS(3, 'senderId')
    ..a<Int64>(4, 'lamportClock', PbFieldType.OU6, defaultOrMaker: Int64.ZERO)
    ..a<List<int>>(5, 'payload', PbFieldType.OY)
    ..a<List<int>>(6, 'signature', PbFieldType.OY)
    ..hasRequiredFields = false;

  LanFrame() : super();
  factory LanFrame.fromBuffer(List<int> i) => LanFrame()..mergeFromBuffer(i);

  @override
  BuilderInfo get info_ => _i;
  @override
  LanFrame createEmptyInstance() => LanFrame();
  @override
  LanFrame clone() => LanFrame()..mergeFromMessage(this);

  int get protocolVersion => $_getIZ(0);
  set protocolVersion(int v) => $_setUnsignedInt32(0, v);

  FrameType get type => $_getN(1);
  set type(FrameType v) => setField(2, v);

  String get senderId => $_getSZ(2);
  set senderId(String v) => $_setString(2, v);

  Int64 get lamportClock => $_getI64(3);
  set lamportClock(Int64 v) => $_setInt64(3, v);

  List<int> get payload => $_getN(4);
  set payload(List<int> v) => $_setBytes(4, v);

  List<int> get signature => $_getN(5);
  set signature(List<int> v) => $_setBytes(5, v);
}

class HelloPayload extends GeneratedMessage {
  static final BuilderInfo _i = BuilderInfo('HelloPayload', package: const PackageName('lanchat.v1'))
    ..a<List<int>>(1, 'ed25519PublicKey', PbFieldType.OY)
    ..a<List<int>>(2, 'x25519EphemeralKey', PbFieldType.OY)
    ..aOS(3, 'displayName')
    ..a<int>(4, 'avatarColor', PbFieldType.OU3)
    ..a<int>(5, 'listenPort', PbFieldType.OU3)
    ..a<List<int>>(6, 'noiseHandshakeData', PbFieldType.OY)
    ..hasRequiredFields = false;

  HelloPayload() : super();
  factory HelloPayload.fromBuffer(List<int> i) => HelloPayload()..mergeFromBuffer(i);

  @override
  BuilderInfo get info_ => _i;
  @override
  HelloPayload createEmptyInstance() => HelloPayload();
  @override
  HelloPayload clone() => HelloPayload()..mergeFromMessage(this);

  List<int> get ed25519PublicKey => $_getN(0);
  set ed25519PublicKey(List<int> v) => $_setBytes(0, v);

  List<int> get x25519EphemeralKey => $_getN(1);
  set x25519EphemeralKey(List<int> v) => $_setBytes(1, v);

  String get displayName => $_getSZ(2);
  set displayName(String v) => $_setString(2, v);

  int get avatarColor => $_getIZ(3);
  set avatarColor(int v) => $_setUnsignedInt32(3, v);

  int get listenPort => $_getIZ(4);
  set listenPort(int v) => $_setUnsignedInt32(4, v);

  List<int> get noiseHandshakeData => $_getN(5);
  set noiseHandshakeData(List<int> v) => $_setBytes(5, v);
}

class PresencePayload extends GeneratedMessage {
  static final BuilderInfo _i = BuilderInfo('PresencePayload', package: const PackageName('lanchat.v1'))
    ..aOS(1, 'displayName')
    ..a<int>(2, 'avatarColor', PbFieldType.OU3)
    ..aOB(3, 'isOnline')
    ..aOB(4, 'isHost')
    ..aOS(5, 'roomId')
    ..a<Int64>(6, 'hostEpoch', PbFieldType.OU6, defaultOrMaker: Int64.ZERO)
    ..a<int>(7, 'listenPort', PbFieldType.OU3)
    ..hasRequiredFields = false;

  PresencePayload() : super();
  factory PresencePayload.fromBuffer(List<int> i) => PresencePayload()..mergeFromBuffer(i);

  @override
  BuilderInfo get info_ => _i;
  @override
  PresencePayload createEmptyInstance() => PresencePayload();
  @override
  PresencePayload clone() => PresencePayload()..mergeFromMessage(this);

  String get displayName => $_getSZ(0);
  set displayName(String v) => $_setString(0, v);

  int get avatarColor => $_getIZ(1);
  set avatarColor(int v) => $_setUnsignedInt32(1, v);

  bool get isOnline => $_getBF(2);
  set isOnline(bool v) => $_setBool(2, v);

  bool get isHost => $_getBF(3);
  set isHost(bool v) => $_setBool(3, v);

  String get roomId => $_getSZ(4);
  set roomId(String v) => $_setString(4, v);

  Int64 get hostEpoch => $_getI64(5);
  set hostEpoch(Int64 v) => $_setInt64(5, v);

  int get listenPort => $_getIZ(6);
  set listenPort(int v) => $_setUnsignedInt32(6, v);
}

class MsgPayload extends GeneratedMessage {
  static final BuilderInfo _i = BuilderInfo('MsgPayload', package: const PackageName('lanchat.v1'))
    ..aOS(1, 'messageId')
    ..aOS(2, 'roomId')
    ..e<MessageKind>(3, 'kind', PbFieldType.OE, defaultOrMaker: MessageKind.text, valueOf: MessageKind.valueOf, enumValues: MessageKind.values)
    ..aOS(4, 'targetMessageId')
    ..a<List<int>>(5, 'nonce', PbFieldType.OY)
    ..a<List<int>>(6, 'ciphertext', PbFieldType.OY)
    ..a<int>(7, 'ttlSeconds', PbFieldType.OU3)
    ..a<Int64>(8, 'sentAtMs', PbFieldType.OU6, defaultOrMaker: Int64.ZERO)
    ..hasRequiredFields = false;

  MsgPayload() : super();
  factory MsgPayload.fromBuffer(List<int> i) => MsgPayload()..mergeFromBuffer(i);

  @override
  BuilderInfo get info_ => _i;
  @override
  MsgPayload createEmptyInstance() => MsgPayload();
  @override
  MsgPayload clone() => MsgPayload()..mergeFromMessage(this);

  String get messageId => $_getSZ(0);
  set messageId(String v) => $_setString(0, v);

  String get roomId => $_getSZ(1);
  set roomId(String v) => $_setString(1, v);

  MessageKind get kind => $_getN(2);
  set kind(MessageKind v) => setField(3, v);

  String get targetMessageId => $_getSZ(3);
  set targetMessageId(String v) => $_setString(3, v);

  List<int> get nonce => $_getN(4);
  set nonce(List<int> v) => $_setBytes(4, v);

  List<int> get ciphertext => $_getN(5);
  set ciphertext(List<int> v) => $_setBytes(5, v);

  int get ttlSeconds => $_getIZ(6);
  set ttlSeconds(int v) => $_setUnsignedInt32(6, v);

  Int64 get sentAtMs => $_getI64(7);
  set sentAtMs(Int64 v) => $_setInt64(7, v);
}

class AckPayload extends GeneratedMessage {
  static final BuilderInfo _i = BuilderInfo('AckPayload', package: const PackageName('lanchat.v1'))
    ..aOS(1, 'messageId')
    ..aOS(2, 'roomId')
    ..hasRequiredFields = false;

  AckPayload() : super();
  factory AckPayload.fromBuffer(List<int> i) => AckPayload()..mergeFromBuffer(i);

  @override
  BuilderInfo get info_ => _i;
  @override
  AckPayload createEmptyInstance() => AckPayload();
  @override
  AckPayload clone() => AckPayload()..mergeFromMessage(this);

  String get messageId => $_getSZ(0);
  set messageId(String v) => $_setString(0, v);

  String get roomId => $_getSZ(1);
  set roomId(String v) => $_setString(1, v);
}

class ReadPayload extends GeneratedMessage {
  static final BuilderInfo _i = BuilderInfo('ReadPayload', package: const PackageName('lanchat.v1'))
    ..aOS(1, 'roomId')
    ..aOS(2, 'upToMessageId')
    ..a<Int64>(3, 'upToLamport', PbFieldType.OU6, defaultOrMaker: Int64.ZERO)
    ..hasRequiredFields = false;

  ReadPayload() : super();
  factory ReadPayload.fromBuffer(List<int> i) => ReadPayload()..mergeFromBuffer(i);

  @override
  BuilderInfo get info_ => _i;
  @override
  ReadPayload createEmptyInstance() => ReadPayload();
  @override
  ReadPayload clone() => ReadPayload()..mergeFromMessage(this);

  String get roomId => $_getSZ(0);
  set roomId(String v) => $_setString(0, v);

  String get upToMessageId => $_getSZ(1);
  set upToMessageId(String v) => $_setString(1, v);

  Int64 get upToLamport => $_getI64(2);
  set upToLamport(Int64 v) => $_setInt64(2, v);
}

class TypingPayload extends GeneratedMessage {
  static final BuilderInfo _i = BuilderInfo('TypingPayload', package: const PackageName('lanchat.v1'))
    ..aOS(1, 'roomId')
    ..aOB(2, 'isTyping')
    ..hasRequiredFields = false;

  TypingPayload() : super();
  factory TypingPayload.fromBuffer(List<int> i) => TypingPayload()..mergeFromBuffer(i);

  @override
  BuilderInfo get info_ => _i;
  @override
  TypingPayload createEmptyInstance() => TypingPayload();
  @override
  TypingPayload clone() => TypingPayload()..mergeFromMessage(this);

  String get roomId => $_getSZ(0);
  set roomId(String v) => $_setString(0, v);

  bool get isTyping => $_getBF(1);
  set isTyping(bool v) => $_setBool(1, v);
}

class FileOfferPayload extends GeneratedMessage {
  static final BuilderInfo _i = BuilderInfo('FileOfferPayload', package: const PackageName('lanchat.v1'))
    ..aOS(1, 'fileId')
    ..aOS(2, 'roomId')
    ..aOS(3, 'fileName')
    ..aOS(4, 'mimeType')
    ..a<Int64>(5, 'totalBytes', PbFieldType.OU6, defaultOrMaker: Int64.ZERO)
    ..a<int>(6, 'chunkSize', PbFieldType.OU3)
    ..a<int>(7, 'totalChunks', PbFieldType.OU3)
    ..a<List<int>>(8, 'sha256Digest', PbFieldType.OY)
    ..a<List<int>>(9, 'thumbnailBytes', PbFieldType.OY)
    ..hasRequiredFields = false;

  FileOfferPayload() : super();
  factory FileOfferPayload.fromBuffer(List<int> i) => FileOfferPayload()..mergeFromBuffer(i);

  @override
  BuilderInfo get info_ => _i;
  @override
  FileOfferPayload createEmptyInstance() => FileOfferPayload();
  @override
  FileOfferPayload clone() => FileOfferPayload()..mergeFromMessage(this);

  String get fileId => $_getSZ(0);
  set fileId(String v) => $_setString(0, v);

  String get roomId => $_getSZ(1);
  set roomId(String v) => $_setString(1, v);

  String get fileName => $_getSZ(2);
  set fileName(String v) => $_setString(2, v);

  String get mimeType => $_getSZ(3);
  set mimeType(String v) => $_setString(3, v);

  Int64 get totalBytes => $_getI64(4);
  set totalBytes(Int64 v) => $_setInt64(4, v);

  int get chunkSize => $_getIZ(5);
  set chunkSize(int v) => $_setUnsignedInt32(5, v);

  int get totalChunks => $_getIZ(6);
  set totalChunks(int v) => $_setUnsignedInt32(6, v);

  List<int> get sha256Digest => $_getN(7);
  set sha256Digest(List<int> v) => $_setBytes(7, v);

  List<int> get thumbnailBytes => $_getN(8);
  set thumbnailBytes(List<int> v) => $_setBytes(8, v);
}

class FileChunkPayload extends GeneratedMessage {
  static final BuilderInfo _i = BuilderInfo('FileChunkPayload', package: const PackageName('lanchat.v1'))
    ..aOS(1, 'fileId')
    ..a<int>(2, 'chunkIndex', PbFieldType.OU3)
    ..a<List<int>>(3, 'nonce', PbFieldType.OY)
    ..a<List<int>>(4, 'ciphertext', PbFieldType.OY)
    ..hasRequiredFields = false;

  FileChunkPayload() : super();
  factory FileChunkPayload.fromBuffer(List<int> i) => FileChunkPayload()..mergeFromBuffer(i);

  @override
  BuilderInfo get info_ => _i;
  @override
  FileChunkPayload createEmptyInstance() => FileChunkPayload();
  @override
  FileChunkPayload clone() => FileChunkPayload()..mergeFromMessage(this);

  String get fileId => $_getSZ(0);
  set fileId(String v) => $_setString(0, v);

  int get chunkIndex => $_getIZ(1);
  set chunkIndex(int v) => $_setUnsignedInt32(1, v);

  List<int> get nonce => $_getN(2);
  set nonce(List<int> v) => $_setBytes(2, v);

  List<int> get ciphertext => $_getN(3);
  set ciphertext(List<int> v) => $_setBytes(3, v);
}

class FileAckPayload extends GeneratedMessage {
  static final BuilderInfo _i = BuilderInfo('FileAckPayload', package: const PackageName('lanchat.v1'))
    ..aOS(1, 'fileId')
    ..a<int>(2, 'nextChunkIndex', PbFieldType.OU3)
    ..aOB(3, 'completed')
    ..aOB(4, 'rejected')
    ..hasRequiredFields = false;

  FileAckPayload() : super();
  factory FileAckPayload.fromBuffer(List<int> i) => FileAckPayload()..mergeFromBuffer(i);

  @override
  BuilderInfo get info_ => _i;
  @override
  FileAckPayload createEmptyInstance() => FileAckPayload();
  @override
  FileAckPayload clone() => FileAckPayload()..mergeFromMessage(this);

  String get fileId => $_getSZ(0);
  set fileId(String v) => $_setString(0, v);

  int get nextChunkIndex => $_getIZ(1);
  set nextChunkIndex(int v) => $_setUnsignedInt32(1, v);

  bool get completed => $_getBF(2);
  set completed(bool v) => $_setBool(2, v);

  bool get rejected => $_getBF(3);
  set rejected(bool v) => $_setBool(3, v);
}

class SyncCursor extends GeneratedMessage {
  static final BuilderInfo _i = BuilderInfo('SyncCursor', package: const PackageName('lanchat.v1'))
    ..aOS(1, 'senderId')
    ..a<Int64>(2, 'maxLamport', PbFieldType.OU6, defaultOrMaker: Int64.ZERO)
    ..hasRequiredFields = false;

  SyncCursor() : super();
  factory SyncCursor.fromBuffer(List<int> i) => SyncCursor()..mergeFromBuffer(i);

  @override
  BuilderInfo get info_ => _i;
  @override
  SyncCursor createEmptyInstance() => SyncCursor();
  @override
  SyncCursor clone() => SyncCursor()..mergeFromMessage(this);

  String get senderId => $_getSZ(0);
  set senderId(String v) => $_setString(0, v);

  Int64 get maxLamport => $_getI64(1);
  set maxLamport(Int64 v) => $_setInt64(1, v);
}

class SyncReqPayload extends GeneratedMessage {
  static final BuilderInfo _i = BuilderInfo('SyncReqPayload', package: const PackageName('lanchat.v1'))
    ..aOS(1, 'roomId')
    ..pc<SyncCursor>(2, 'cursors', PbFieldType.PM, subBuilder: SyncCursor.new)
    ..hasRequiredFields = false;

  SyncReqPayload() : super();
  factory SyncReqPayload.fromBuffer(List<int> i) => SyncReqPayload()..mergeFromBuffer(i);

  @override
  BuilderInfo get info_ => _i;
  @override
  SyncReqPayload createEmptyInstance() => SyncReqPayload();
  @override
  SyncReqPayload clone() => SyncReqPayload()..mergeFromMessage(this);

  String get roomId => $_getSZ(0);
  set roomId(String v) => $_setString(0, v);

  List<SyncCursor> get cursors => $_getList(1);
}

class SyncResPayload extends GeneratedMessage {
  static final BuilderInfo _i = BuilderInfo('SyncResPayload', package: const PackageName('lanchat.v1'))
    ..aOS(1, 'roomId')
    ..pc<MsgPayload>(2, 'messages', PbFieldType.PM, subBuilder: MsgPayload.new)
    ..aOB(3, 'hasMore')
    ..hasRequiredFields = false;

  SyncResPayload() : super();
  factory SyncResPayload.fromBuffer(List<int> i) => SyncResPayload()..mergeFromBuffer(i);

  @override
  BuilderInfo get info_ => _i;
  @override
  SyncResPayload createEmptyInstance() => SyncResPayload();
  @override
  SyncResPayload clone() => SyncResPayload()..mergeFromMessage(this);

  String get roomId => $_getSZ(0);
  set roomId(String v) => $_setString(0, v);

  List<MsgPayload> get messages => $_getList(1);

  bool get hasMore => $_getBF(2);
  set hasMore(bool v) => $_setBool(2, v);
}
