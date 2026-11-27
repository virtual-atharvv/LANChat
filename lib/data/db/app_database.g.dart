// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $PeersTableTable extends PeersTable
    with TableInfo<$PeersTableTable, PeersTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PeersTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _peerIdMeta = const VerificationMeta('peerId');
  @override
  late final GeneratedColumn<String> peerId = GeneratedColumn<String>(
      'peer_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _displayNameMeta =
      const VerificationMeta('displayName');
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
      'display_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _avatarColorMeta =
      const VerificationMeta('avatarColor');
  @override
  late final GeneratedColumn<int> avatarColor = GeneratedColumn<int>(
      'avatar_color', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _ed25519PublicKeyMeta =
      const VerificationMeta('ed25519PublicKey');
  @override
  late final GeneratedColumn<Uint8List> ed25519PublicKey =
      GeneratedColumn<Uint8List>('ed25519_public_key', aliasedName, false,
          type: DriftSqlType.blob, requiredDuringInsert: true);
  static const VerificationMeta _fingerprintMeta =
      const VerificationMeta('fingerprint');
  @override
  late final GeneratedColumn<String> fingerprint = GeneratedColumn<String>(
      'fingerprint', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _trustStatusMeta =
      const VerificationMeta('trustStatus');
  @override
  late final GeneratedColumn<int> trustStatus = GeneratedColumn<int>(
      'trust_status', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _lastSeenAtMeta =
      const VerificationMeta('lastSeenAt');
  @override
  late final GeneratedColumn<DateTime> lastSeenAt = GeneratedColumn<DateTime>(
      'last_seen_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        peerId,
        displayName,
        avatarColor,
        ed25519PublicKey,
        fingerprint,
        trustStatus,
        lastSeenAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'peers_table';
  @override
  VerificationContext validateIntegrity(Insertable<PeersTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('peer_id')) {
      context.handle(_peerIdMeta,
          peerId.isAcceptableOrUnknown(data['peer_id']!, _peerIdMeta));
    } else if (isInserting) {
      context.missing(_peerIdMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
          _displayNameMeta,
          displayName.isAcceptableOrUnknown(
              data['display_name']!, _displayNameMeta));
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('avatar_color')) {
      context.handle(
          _avatarColorMeta,
          avatarColor.isAcceptableOrUnknown(
              data['avatar_color']!, _avatarColorMeta));
    } else if (isInserting) {
      context.missing(_avatarColorMeta);
    }
    if (data.containsKey('ed25519_public_key')) {
      context.handle(
          _ed25519PublicKeyMeta,
          ed25519PublicKey.isAcceptableOrUnknown(
              data['ed25519_public_key']!, _ed25519PublicKeyMeta));
    } else if (isInserting) {
      context.missing(_ed25519PublicKeyMeta);
    }
    if (data.containsKey('fingerprint')) {
      context.handle(
          _fingerprintMeta,
          fingerprint.isAcceptableOrUnknown(
              data['fingerprint']!, _fingerprintMeta));
    } else if (isInserting) {
      context.missing(_fingerprintMeta);
    }
    if (data.containsKey('trust_status')) {
      context.handle(
          _trustStatusMeta,
          trustStatus.isAcceptableOrUnknown(
              data['trust_status']!, _trustStatusMeta));
    }
    if (data.containsKey('last_seen_at')) {
      context.handle(
          _lastSeenAtMeta,
          lastSeenAt.isAcceptableOrUnknown(
              data['last_seen_at']!, _lastSeenAtMeta));
    } else if (isInserting) {
      context.missing(_lastSeenAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {peerId};
  @override
  PeersTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PeersTableData(
      peerId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}peer_id'])!,
      displayName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}display_name'])!,
      avatarColor: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}avatar_color'])!,
      ed25519PublicKey: attachedDatabase.typeMapping.read(
          DriftSqlType.blob, data['${effectivePrefix}ed25519_public_key'])!,
      fingerprint: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}fingerprint'])!,
      trustStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}trust_status'])!,
      lastSeenAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}last_seen_at'])!,
    );
  }

  @override
  $PeersTableTable createAlias(String alias) {
    return $PeersTableTable(attachedDatabase, alias);
  }
}

class PeersTableData extends DataClass implements Insertable<PeersTableData> {
  final String peerId;
  final String displayName;
  final int avatarColor;
  final Uint8List ed25519PublicKey;
  final String fingerprint;
  final int trustStatus;
  final DateTime lastSeenAt;
  const PeersTableData(
      {required this.peerId,
      required this.displayName,
      required this.avatarColor,
      required this.ed25519PublicKey,
      required this.fingerprint,
      required this.trustStatus,
      required this.lastSeenAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['peer_id'] = Variable<String>(peerId);
    map['display_name'] = Variable<String>(displayName);
    map['avatar_color'] = Variable<int>(avatarColor);
    map['ed25519_public_key'] = Variable<Uint8List>(ed25519PublicKey);
    map['fingerprint'] = Variable<String>(fingerprint);
    map['trust_status'] = Variable<int>(trustStatus);
    map['last_seen_at'] = Variable<DateTime>(lastSeenAt);
    return map;
  }

  PeersTableCompanion toCompanion(bool nullToAbsent) {
    return PeersTableCompanion(
      peerId: Value(peerId),
      displayName: Value(displayName),
      avatarColor: Value(avatarColor),
      ed25519PublicKey: Value(ed25519PublicKey),
      fingerprint: Value(fingerprint),
      trustStatus: Value(trustStatus),
      lastSeenAt: Value(lastSeenAt),
    );
  }

  factory PeersTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PeersTableData(
      peerId: serializer.fromJson<String>(json['peerId']),
      displayName: serializer.fromJson<String>(json['displayName']),
      avatarColor: serializer.fromJson<int>(json['avatarColor']),
      ed25519PublicKey:
          serializer.fromJson<Uint8List>(json['ed25519PublicKey']),
      fingerprint: serializer.fromJson<String>(json['fingerprint']),
      trustStatus: serializer.fromJson<int>(json['trustStatus']),
      lastSeenAt: serializer.fromJson<DateTime>(json['lastSeenAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'peerId': serializer.toJson<String>(peerId),
      'displayName': serializer.toJson<String>(displayName),
      'avatarColor': serializer.toJson<int>(avatarColor),
      'ed25519PublicKey': serializer.toJson<Uint8List>(ed25519PublicKey),
      'fingerprint': serializer.toJson<String>(fingerprint),
      'trustStatus': serializer.toJson<int>(trustStatus),
      'lastSeenAt': serializer.toJson<DateTime>(lastSeenAt),
    };
  }

  PeersTableData copyWith(
          {String? peerId,
          String? displayName,
          int? avatarColor,
          Uint8List? ed25519PublicKey,
          String? fingerprint,
          int? trustStatus,
          DateTime? lastSeenAt}) =>
      PeersTableData(
        peerId: peerId ?? this.peerId,
        displayName: displayName ?? this.displayName,
        avatarColor: avatarColor ?? this.avatarColor,
        ed25519PublicKey: ed25519PublicKey ?? this.ed25519PublicKey,
        fingerprint: fingerprint ?? this.fingerprint,
        trustStatus: trustStatus ?? this.trustStatus,
        lastSeenAt: lastSeenAt ?? this.lastSeenAt,
      );
  PeersTableData copyWithCompanion(PeersTableCompanion data) {
    return PeersTableData(
      peerId: data.peerId.present ? data.peerId.value : this.peerId,
      displayName:
          data.displayName.present ? data.displayName.value : this.displayName,
      avatarColor:
          data.avatarColor.present ? data.avatarColor.value : this.avatarColor,
      ed25519PublicKey: data.ed25519PublicKey.present
          ? data.ed25519PublicKey.value
          : this.ed25519PublicKey,
      fingerprint:
          data.fingerprint.present ? data.fingerprint.value : this.fingerprint,
      trustStatus:
          data.trustStatus.present ? data.trustStatus.value : this.trustStatus,
      lastSeenAt:
          data.lastSeenAt.present ? data.lastSeenAt.value : this.lastSeenAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PeersTableData(')
          ..write('peerId: $peerId, ')
          ..write('displayName: $displayName, ')
          ..write('avatarColor: $avatarColor, ')
          ..write('ed25519PublicKey: $ed25519PublicKey, ')
          ..write('fingerprint: $fingerprint, ')
          ..write('trustStatus: $trustStatus, ')
          ..write('lastSeenAt: $lastSeenAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      peerId,
      displayName,
      avatarColor,
      $driftBlobEquality.hash(ed25519PublicKey),
      fingerprint,
      trustStatus,
      lastSeenAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PeersTableData &&
          other.peerId == this.peerId &&
          other.displayName == this.displayName &&
          other.avatarColor == this.avatarColor &&
          $driftBlobEquality.equals(
              other.ed25519PublicKey, this.ed25519PublicKey) &&
          other.fingerprint == this.fingerprint &&
          other.trustStatus == this.trustStatus &&
          other.lastSeenAt == this.lastSeenAt);
}

class PeersTableCompanion extends UpdateCompanion<PeersTableData> {
  final Value<String> peerId;
  final Value<String> displayName;
  final Value<int> avatarColor;
  final Value<Uint8List> ed25519PublicKey;
  final Value<String> fingerprint;
  final Value<int> trustStatus;
  final Value<DateTime> lastSeenAt;
  final Value<int> rowid;
  const PeersTableCompanion({
    this.peerId = const Value.absent(),
    this.displayName = const Value.absent(),
    this.avatarColor = const Value.absent(),
    this.ed25519PublicKey = const Value.absent(),
    this.fingerprint = const Value.absent(),
    this.trustStatus = const Value.absent(),
    this.lastSeenAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PeersTableCompanion.insert({
    required String peerId,
    required String displayName,
    required int avatarColor,
    required Uint8List ed25519PublicKey,
    required String fingerprint,
    this.trustStatus = const Value.absent(),
    required DateTime lastSeenAt,
    this.rowid = const Value.absent(),
  })  : peerId = Value(peerId),
        displayName = Value(displayName),
        avatarColor = Value(avatarColor),
        ed25519PublicKey = Value(ed25519PublicKey),
        fingerprint = Value(fingerprint),
        lastSeenAt = Value(lastSeenAt);
  static Insertable<PeersTableData> custom({
    Expression<String>? peerId,
    Expression<String>? displayName,
    Expression<int>? avatarColor,
    Expression<Uint8List>? ed25519PublicKey,
    Expression<String>? fingerprint,
    Expression<int>? trustStatus,
    Expression<DateTime>? lastSeenAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (peerId != null) 'peer_id': peerId,
      if (displayName != null) 'display_name': displayName,
      if (avatarColor != null) 'avatar_color': avatarColor,
      if (ed25519PublicKey != null) 'ed25519_public_key': ed25519PublicKey,
      if (fingerprint != null) 'fingerprint': fingerprint,
      if (trustStatus != null) 'trust_status': trustStatus,
      if (lastSeenAt != null) 'last_seen_at': lastSeenAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PeersTableCompanion copyWith(
      {Value<String>? peerId,
      Value<String>? displayName,
      Value<int>? avatarColor,
      Value<Uint8List>? ed25519PublicKey,
      Value<String>? fingerprint,
      Value<int>? trustStatus,
      Value<DateTime>? lastSeenAt,
      Value<int>? rowid}) {
    return PeersTableCompanion(
      peerId: peerId ?? this.peerId,
      displayName: displayName ?? this.displayName,
      avatarColor: avatarColor ?? this.avatarColor,
      ed25519PublicKey: ed25519PublicKey ?? this.ed25519PublicKey,
      fingerprint: fingerprint ?? this.fingerprint,
      trustStatus: trustStatus ?? this.trustStatus,
      lastSeenAt: lastSeenAt ?? this.lastSeenAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (peerId.present) {
      map['peer_id'] = Variable<String>(peerId.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (avatarColor.present) {
      map['avatar_color'] = Variable<int>(avatarColor.value);
    }
    if (ed25519PublicKey.present) {
      map['ed25519_public_key'] = Variable<Uint8List>(ed25519PublicKey.value);
    }
    if (fingerprint.present) {
      map['fingerprint'] = Variable<String>(fingerprint.value);
    }
    if (trustStatus.present) {
      map['trust_status'] = Variable<int>(trustStatus.value);
    }
    if (lastSeenAt.present) {
      map['last_seen_at'] = Variable<DateTime>(lastSeenAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PeersTableCompanion(')
          ..write('peerId: $peerId, ')
          ..write('displayName: $displayName, ')
          ..write('avatarColor: $avatarColor, ')
          ..write('ed25519PublicKey: $ed25519PublicKey, ')
          ..write('fingerprint: $fingerprint, ')
          ..write('trustStatus: $trustStatus, ')
          ..write('lastSeenAt: $lastSeenAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RoomsTableTable extends RoomsTable
    with TableInfo<$RoomsTableTable, RoomsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoomsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _roomIdMeta = const VerificationMeta('roomId');
  @override
  late final GeneratedColumn<String> roomId = GeneratedColumn<String>(
      'room_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _roomTypeMeta =
      const VerificationMeta('roomType');
  @override
  late final GeneratedColumn<int> roomType = GeneratedColumn<int>(
      'room_type', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _isHostMeta = const VerificationMeta('isHost');
  @override
  late final GeneratedColumn<bool> isHost = GeneratedColumn<bool>(
      'is_host', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_host" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _hostPeerIdMeta =
      const VerificationMeta('hostPeerId');
  @override
  late final GeneratedColumn<String> hostPeerId = GeneratedColumn<String>(
      'host_peer_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _defaultTtlSecondsMeta =
      const VerificationMeta('defaultTtlSeconds');
  @override
  late final GeneratedColumn<int> defaultTtlSeconds = GeneratedColumn<int>(
      'default_ttl_seconds', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _isPassphraseProtectedMeta =
      const VerificationMeta('isPassphraseProtected');
  @override
  late final GeneratedColumn<bool> isPassphraseProtected =
      GeneratedColumn<bool>('is_passphrase_protected', aliasedName, false,
          type: DriftSqlType.bool,
          requiredDuringInsert: false,
          defaultConstraints: GeneratedColumn.constraintIsAlways(
              'CHECK ("is_passphrase_protected" IN (0, 1))'),
          defaultValue: const Constant(false));
  static const VerificationMeta _unreadCountMeta =
      const VerificationMeta('unreadCount');
  @override
  late final GeneratedColumn<int> unreadCount = GeneratedColumn<int>(
      'unread_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        roomId,
        name,
        roomType,
        isHost,
        hostPeerId,
        defaultTtlSeconds,
        isPassphraseProtected,
        unreadCount,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'rooms_table';
  @override
  VerificationContext validateIntegrity(Insertable<RoomsTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('room_id')) {
      context.handle(_roomIdMeta,
          roomId.isAcceptableOrUnknown(data['room_id']!, _roomIdMeta));
    } else if (isInserting) {
      context.missing(_roomIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('room_type')) {
      context.handle(_roomTypeMeta,
          roomType.isAcceptableOrUnknown(data['room_type']!, _roomTypeMeta));
    } else if (isInserting) {
      context.missing(_roomTypeMeta);
    }
    if (data.containsKey('is_host')) {
      context.handle(_isHostMeta,
          isHost.isAcceptableOrUnknown(data['is_host']!, _isHostMeta));
    }
    if (data.containsKey('host_peer_id')) {
      context.handle(
          _hostPeerIdMeta,
          hostPeerId.isAcceptableOrUnknown(
              data['host_peer_id']!, _hostPeerIdMeta));
    } else if (isInserting) {
      context.missing(_hostPeerIdMeta);
    }
    if (data.containsKey('default_ttl_seconds')) {
      context.handle(
          _defaultTtlSecondsMeta,
          defaultTtlSeconds.isAcceptableOrUnknown(
              data['default_ttl_seconds']!, _defaultTtlSecondsMeta));
    }
    if (data.containsKey('is_passphrase_protected')) {
      context.handle(
          _isPassphraseProtectedMeta,
          isPassphraseProtected.isAcceptableOrUnknown(
              data['is_passphrase_protected']!, _isPassphraseProtectedMeta));
    }
    if (data.containsKey('unread_count')) {
      context.handle(
          _unreadCountMeta,
          unreadCount.isAcceptableOrUnknown(
              data['unread_count']!, _unreadCountMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {roomId};
  @override
  RoomsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RoomsTableData(
      roomId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}room_id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      roomType: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}room_type'])!,
      isHost: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_host'])!,
      hostPeerId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}host_peer_id'])!,
      defaultTtlSeconds: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}default_ttl_seconds'])!,
      isPassphraseProtected: attachedDatabase.typeMapping.read(
          DriftSqlType.bool,
          data['${effectivePrefix}is_passphrase_protected'])!,
      unreadCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}unread_count'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $RoomsTableTable createAlias(String alias) {
    return $RoomsTableTable(attachedDatabase, alias);
  }
}

class RoomsTableData extends DataClass implements Insertable<RoomsTableData> {
  final String roomId;
  final String name;
  final int roomType;
  final bool isHost;
  final String hostPeerId;
  final int defaultTtlSeconds;
  final bool isPassphraseProtected;
  final int unreadCount;
  final DateTime createdAt;
  const RoomsTableData(
      {required this.roomId,
      required this.name,
      required this.roomType,
      required this.isHost,
      required this.hostPeerId,
      required this.defaultTtlSeconds,
      required this.isPassphraseProtected,
      required this.unreadCount,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['room_id'] = Variable<String>(roomId);
    map['name'] = Variable<String>(name);
    map['room_type'] = Variable<int>(roomType);
    map['is_host'] = Variable<bool>(isHost);
    map['host_peer_id'] = Variable<String>(hostPeerId);
    map['default_ttl_seconds'] = Variable<int>(defaultTtlSeconds);
    map['is_passphrase_protected'] = Variable<bool>(isPassphraseProtected);
    map['unread_count'] = Variable<int>(unreadCount);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  RoomsTableCompanion toCompanion(bool nullToAbsent) {
    return RoomsTableCompanion(
      roomId: Value(roomId),
      name: Value(name),
      roomType: Value(roomType),
      isHost: Value(isHost),
      hostPeerId: Value(hostPeerId),
      defaultTtlSeconds: Value(defaultTtlSeconds),
      isPassphraseProtected: Value(isPassphraseProtected),
      unreadCount: Value(unreadCount),
      createdAt: Value(createdAt),
    );
  }

  factory RoomsTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RoomsTableData(
      roomId: serializer.fromJson<String>(json['roomId']),
      name: serializer.fromJson<String>(json['name']),
      roomType: serializer.fromJson<int>(json['roomType']),
      isHost: serializer.fromJson<bool>(json['isHost']),
      hostPeerId: serializer.fromJson<String>(json['hostPeerId']),
      defaultTtlSeconds: serializer.fromJson<int>(json['defaultTtlSeconds']),
      isPassphraseProtected:
          serializer.fromJson<bool>(json['isPassphraseProtected']),
      unreadCount: serializer.fromJson<int>(json['unreadCount']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'roomId': serializer.toJson<String>(roomId),
      'name': serializer.toJson<String>(name),
      'roomType': serializer.toJson<int>(roomType),
      'isHost': serializer.toJson<bool>(isHost),
      'hostPeerId': serializer.toJson<String>(hostPeerId),
      'defaultTtlSeconds': serializer.toJson<int>(defaultTtlSeconds),
      'isPassphraseProtected': serializer.toJson<bool>(isPassphraseProtected),
      'unreadCount': serializer.toJson<int>(unreadCount),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  RoomsTableData copyWith(
          {String? roomId,
          String? name,
          int? roomType,
          bool? isHost,
          String? hostPeerId,
          int? defaultTtlSeconds,
          bool? isPassphraseProtected,
          int? unreadCount,
          DateTime? createdAt}) =>
      RoomsTableData(
        roomId: roomId ?? this.roomId,
        name: name ?? this.name,
        roomType: roomType ?? this.roomType,
        isHost: isHost ?? this.isHost,
        hostPeerId: hostPeerId ?? this.hostPeerId,
        defaultTtlSeconds: defaultTtlSeconds ?? this.defaultTtlSeconds,
        isPassphraseProtected:
            isPassphraseProtected ?? this.isPassphraseProtected,
        unreadCount: unreadCount ?? this.unreadCount,
        createdAt: createdAt ?? this.createdAt,
      );
  RoomsTableData copyWithCompanion(RoomsTableCompanion data) {
    return RoomsTableData(
      roomId: data.roomId.present ? data.roomId.value : this.roomId,
      name: data.name.present ? data.name.value : this.name,
      roomType: data.roomType.present ? data.roomType.value : this.roomType,
      isHost: data.isHost.present ? data.isHost.value : this.isHost,
      hostPeerId:
          data.hostPeerId.present ? data.hostPeerId.value : this.hostPeerId,
      defaultTtlSeconds: data.defaultTtlSeconds.present
          ? data.defaultTtlSeconds.value
          : this.defaultTtlSeconds,
      isPassphraseProtected: data.isPassphraseProtected.present
          ? data.isPassphraseProtected.value
          : this.isPassphraseProtected,
      unreadCount:
          data.unreadCount.present ? data.unreadCount.value : this.unreadCount,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RoomsTableData(')
          ..write('roomId: $roomId, ')
          ..write('name: $name, ')
          ..write('roomType: $roomType, ')
          ..write('isHost: $isHost, ')
          ..write('hostPeerId: $hostPeerId, ')
          ..write('defaultTtlSeconds: $defaultTtlSeconds, ')
          ..write('isPassphraseProtected: $isPassphraseProtected, ')
          ..write('unreadCount: $unreadCount, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(roomId, name, roomType, isHost, hostPeerId,
      defaultTtlSeconds, isPassphraseProtected, unreadCount, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RoomsTableData &&
          other.roomId == this.roomId &&
          other.name == this.name &&
          other.roomType == this.roomType &&
          other.isHost == this.isHost &&
          other.hostPeerId == this.hostPeerId &&
          other.defaultTtlSeconds == this.defaultTtlSeconds &&
          other.isPassphraseProtected == this.isPassphraseProtected &&
          other.unreadCount == this.unreadCount &&
          other.createdAt == this.createdAt);
}

class RoomsTableCompanion extends UpdateCompanion<RoomsTableData> {
  final Value<String> roomId;
  final Value<String> name;
  final Value<int> roomType;
  final Value<bool> isHost;
  final Value<String> hostPeerId;
  final Value<int> defaultTtlSeconds;
  final Value<bool> isPassphraseProtected;
  final Value<int> unreadCount;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const RoomsTableCompanion({
    this.roomId = const Value.absent(),
    this.name = const Value.absent(),
    this.roomType = const Value.absent(),
    this.isHost = const Value.absent(),
    this.hostPeerId = const Value.absent(),
    this.defaultTtlSeconds = const Value.absent(),
    this.isPassphraseProtected = const Value.absent(),
    this.unreadCount = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RoomsTableCompanion.insert({
    required String roomId,
    required String name,
    required int roomType,
    this.isHost = const Value.absent(),
    required String hostPeerId,
    this.defaultTtlSeconds = const Value.absent(),
    this.isPassphraseProtected = const Value.absent(),
    this.unreadCount = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : roomId = Value(roomId),
        name = Value(name),
        roomType = Value(roomType),
        hostPeerId = Value(hostPeerId),
        createdAt = Value(createdAt);
  static Insertable<RoomsTableData> custom({
    Expression<String>? roomId,
    Expression<String>? name,
    Expression<int>? roomType,
    Expression<bool>? isHost,
    Expression<String>? hostPeerId,
    Expression<int>? defaultTtlSeconds,
    Expression<bool>? isPassphraseProtected,
    Expression<int>? unreadCount,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (roomId != null) 'room_id': roomId,
      if (name != null) 'name': name,
      if (roomType != null) 'room_type': roomType,
      if (isHost != null) 'is_host': isHost,
      if (hostPeerId != null) 'host_peer_id': hostPeerId,
      if (defaultTtlSeconds != null) 'default_ttl_seconds': defaultTtlSeconds,
      if (isPassphraseProtected != null)
        'is_passphrase_protected': isPassphraseProtected,
      if (unreadCount != null) 'unread_count': unreadCount,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RoomsTableCompanion copyWith(
      {Value<String>? roomId,
      Value<String>? name,
      Value<int>? roomType,
      Value<bool>? isHost,
      Value<String>? hostPeerId,
      Value<int>? defaultTtlSeconds,
      Value<bool>? isPassphraseProtected,
      Value<int>? unreadCount,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return RoomsTableCompanion(
      roomId: roomId ?? this.roomId,
      name: name ?? this.name,
      roomType: roomType ?? this.roomType,
      isHost: isHost ?? this.isHost,
      hostPeerId: hostPeerId ?? this.hostPeerId,
      defaultTtlSeconds: defaultTtlSeconds ?? this.defaultTtlSeconds,
      isPassphraseProtected:
          isPassphraseProtected ?? this.isPassphraseProtected,
      unreadCount: unreadCount ?? this.unreadCount,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (roomId.present) {
      map['room_id'] = Variable<String>(roomId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (roomType.present) {
      map['room_type'] = Variable<int>(roomType.value);
    }
    if (isHost.present) {
      map['is_host'] = Variable<bool>(isHost.value);
    }
    if (hostPeerId.present) {
      map['host_peer_id'] = Variable<String>(hostPeerId.value);
    }
    if (defaultTtlSeconds.present) {
      map['default_ttl_seconds'] = Variable<int>(defaultTtlSeconds.value);
    }
    if (isPassphraseProtected.present) {
      map['is_passphrase_protected'] =
          Variable<bool>(isPassphraseProtected.value);
    }
    if (unreadCount.present) {
      map['unread_count'] = Variable<int>(unreadCount.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoomsTableCompanion(')
          ..write('roomId: $roomId, ')
          ..write('name: $name, ')
          ..write('roomType: $roomType, ')
          ..write('isHost: $isHost, ')
          ..write('hostPeerId: $hostPeerId, ')
          ..write('defaultTtlSeconds: $defaultTtlSeconds, ')
          ..write('isPassphraseProtected: $isPassphraseProtected, ')
          ..write('unreadCount: $unreadCount, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MessagesTableTable extends MessagesTable
    with TableInfo<$MessagesTableTable, MessagesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MessagesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _messageIdMeta =
      const VerificationMeta('messageId');
  @override
  late final GeneratedColumn<String> messageId = GeneratedColumn<String>(
      'message_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _roomIdMeta = const VerificationMeta('roomId');
  @override
  late final GeneratedColumn<String> roomId = GeneratedColumn<String>(
      'room_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES rooms_table (room_id) ON DELETE CASCADE'));
  static const VerificationMeta _senderIdMeta =
      const VerificationMeta('senderId');
  @override
  late final GeneratedColumn<String> senderId = GeneratedColumn<String>(
      'sender_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _senderNameMeta =
      const VerificationMeta('senderName');
  @override
  late final GeneratedColumn<String> senderName = GeneratedColumn<String>(
      'sender_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
      'body', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _messageTypeMeta =
      const VerificationMeta('messageType');
  @override
  late final GeneratedColumn<int> messageType = GeneratedColumn<int>(
      'message_type', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _lamportTsMeta =
      const VerificationMeta('lamportTs');
  @override
  late final GeneratedColumn<int> lamportTs = GeneratedColumn<int>(
      'lamport_ts', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _sentAtMeta = const VerificationMeta('sentAt');
  @override
  late final GeneratedColumn<DateTime> sentAt = GeneratedColumn<DateTime>(
      'sent_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _deliveryStateMeta =
      const VerificationMeta('deliveryState');
  @override
  late final GeneratedColumn<int> deliveryState = GeneratedColumn<int>(
      'delivery_state', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _replyToMessageIdMeta =
      const VerificationMeta('replyToMessageId');
  @override
  late final GeneratedColumn<String> replyToMessageId = GeneratedColumn<String>(
      'reply_to_message_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _editedAtMeta =
      const VerificationMeta('editedAt');
  @override
  late final GeneratedColumn<DateTime> editedAt = GeneratedColumn<DateTime>(
      'edited_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _isDeletedMeta =
      const VerificationMeta('isDeleted');
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
      'is_deleted', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_deleted" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _isPinnedMeta =
      const VerificationMeta('isPinned');
  @override
  late final GeneratedColumn<bool> isPinned = GeneratedColumn<bool>(
      'is_pinned', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_pinned" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _ttlSecondsMeta =
      const VerificationMeta('ttlSeconds');
  @override
  late final GeneratedColumn<int> ttlSeconds = GeneratedColumn<int>(
      'ttl_seconds', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _expiresAtMeta =
      const VerificationMeta('expiresAt');
  @override
  late final GeneratedColumn<DateTime> expiresAt = GeneratedColumn<DateTime>(
      'expires_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _fileIdMeta = const VerificationMeta('fileId');
  @override
  late final GeneratedColumn<String> fileId = GeneratedColumn<String>(
      'file_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        messageId,
        roomId,
        senderId,
        senderName,
        body,
        messageType,
        lamportTs,
        sentAt,
        deliveryState,
        replyToMessageId,
        editedAt,
        isDeleted,
        isPinned,
        ttlSeconds,
        expiresAt,
        fileId
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'messages_table';
  @override
  VerificationContext validateIntegrity(Insertable<MessagesTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('message_id')) {
      context.handle(_messageIdMeta,
          messageId.isAcceptableOrUnknown(data['message_id']!, _messageIdMeta));
    } else if (isInserting) {
      context.missing(_messageIdMeta);
    }
    if (data.containsKey('room_id')) {
      context.handle(_roomIdMeta,
          roomId.isAcceptableOrUnknown(data['room_id']!, _roomIdMeta));
    } else if (isInserting) {
      context.missing(_roomIdMeta);
    }
    if (data.containsKey('sender_id')) {
      context.handle(_senderIdMeta,
          senderId.isAcceptableOrUnknown(data['sender_id']!, _senderIdMeta));
    } else if (isInserting) {
      context.missing(_senderIdMeta);
    }
    if (data.containsKey('sender_name')) {
      context.handle(
          _senderNameMeta,
          senderName.isAcceptableOrUnknown(
              data['sender_name']!, _senderNameMeta));
    } else if (isInserting) {
      context.missing(_senderNameMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
          _bodyMeta, body.isAcceptableOrUnknown(data['body']!, _bodyMeta));
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('message_type')) {
      context.handle(
          _messageTypeMeta,
          messageType.isAcceptableOrUnknown(
              data['message_type']!, _messageTypeMeta));
    }
    if (data.containsKey('lamport_ts')) {
      context.handle(_lamportTsMeta,
          lamportTs.isAcceptableOrUnknown(data['lamport_ts']!, _lamportTsMeta));
    } else if (isInserting) {
      context.missing(_lamportTsMeta);
    }
    if (data.containsKey('sent_at')) {
      context.handle(_sentAtMeta,
          sentAt.isAcceptableOrUnknown(data['sent_at']!, _sentAtMeta));
    } else if (isInserting) {
      context.missing(_sentAtMeta);
    }
    if (data.containsKey('delivery_state')) {
      context.handle(
          _deliveryStateMeta,
          deliveryState.isAcceptableOrUnknown(
              data['delivery_state']!, _deliveryStateMeta));
    }
    if (data.containsKey('reply_to_message_id')) {
      context.handle(
          _replyToMessageIdMeta,
          replyToMessageId.isAcceptableOrUnknown(
              data['reply_to_message_id']!, _replyToMessageIdMeta));
    }
    if (data.containsKey('edited_at')) {
      context.handle(_editedAtMeta,
          editedAt.isAcceptableOrUnknown(data['edited_at']!, _editedAtMeta));
    }
    if (data.containsKey('is_deleted')) {
      context.handle(_isDeletedMeta,
          isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta));
    }
    if (data.containsKey('is_pinned')) {
      context.handle(_isPinnedMeta,
          isPinned.isAcceptableOrUnknown(data['is_pinned']!, _isPinnedMeta));
    }
    if (data.containsKey('ttl_seconds')) {
      context.handle(
          _ttlSecondsMeta,
          ttlSeconds.isAcceptableOrUnknown(
              data['ttl_seconds']!, _ttlSecondsMeta));
    }
    if (data.containsKey('expires_at')) {
      context.handle(_expiresAtMeta,
          expiresAt.isAcceptableOrUnknown(data['expires_at']!, _expiresAtMeta));
    }
    if (data.containsKey('file_id')) {
      context.handle(_fileIdMeta,
          fileId.isAcceptableOrUnknown(data['file_id']!, _fileIdMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {messageId};
  @override
  MessagesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MessagesTableData(
      messageId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}message_id'])!,
      roomId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}room_id'])!,
      senderId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sender_id'])!,
      senderName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sender_name'])!,
      body: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}body'])!,
      messageType: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}message_type'])!,
      lamportTs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}lamport_ts'])!,
      sentAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}sent_at'])!,
      deliveryState: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}delivery_state'])!,
      replyToMessageId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}reply_to_message_id']),
      editedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}edited_at']),
      isDeleted: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_deleted'])!,
      isPinned: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_pinned'])!,
      ttlSeconds: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}ttl_seconds'])!,
      expiresAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}expires_at']),
      fileId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}file_id']),
    );
  }

  @override
  $MessagesTableTable createAlias(String alias) {
    return $MessagesTableTable(attachedDatabase, alias);
  }
}

class MessagesTableData extends DataClass
    implements Insertable<MessagesTableData> {
  final String messageId;
  final String roomId;
  final String senderId;
  final String senderName;
  final String body;
  final int messageType;
  final int lamportTs;
  final DateTime sentAt;
  final int deliveryState;
  final String? replyToMessageId;
  final DateTime? editedAt;
  final bool isDeleted;
  final bool isPinned;
  final int ttlSeconds;
  final DateTime? expiresAt;
  final String? fileId;
  const MessagesTableData(
      {required this.messageId,
      required this.roomId,
      required this.senderId,
      required this.senderName,
      required this.body,
      required this.messageType,
      required this.lamportTs,
      required this.sentAt,
      required this.deliveryState,
      this.replyToMessageId,
      this.editedAt,
      required this.isDeleted,
      required this.isPinned,
      required this.ttlSeconds,
      this.expiresAt,
      this.fileId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['message_id'] = Variable<String>(messageId);
    map['room_id'] = Variable<String>(roomId);
    map['sender_id'] = Variable<String>(senderId);
    map['sender_name'] = Variable<String>(senderName);
    map['body'] = Variable<String>(body);
    map['message_type'] = Variable<int>(messageType);
    map['lamport_ts'] = Variable<int>(lamportTs);
    map['sent_at'] = Variable<DateTime>(sentAt);
    map['delivery_state'] = Variable<int>(deliveryState);
    if (!nullToAbsent || replyToMessageId != null) {
      map['reply_to_message_id'] = Variable<String>(replyToMessageId);
    }
    if (!nullToAbsent || editedAt != null) {
      map['edited_at'] = Variable<DateTime>(editedAt);
    }
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['is_pinned'] = Variable<bool>(isPinned);
    map['ttl_seconds'] = Variable<int>(ttlSeconds);
    if (!nullToAbsent || expiresAt != null) {
      map['expires_at'] = Variable<DateTime>(expiresAt);
    }
    if (!nullToAbsent || fileId != null) {
      map['file_id'] = Variable<String>(fileId);
    }
    return map;
  }

  MessagesTableCompanion toCompanion(bool nullToAbsent) {
    return MessagesTableCompanion(
      messageId: Value(messageId),
      roomId: Value(roomId),
      senderId: Value(senderId),
      senderName: Value(senderName),
      body: Value(body),
      messageType: Value(messageType),
      lamportTs: Value(lamportTs),
      sentAt: Value(sentAt),
      deliveryState: Value(deliveryState),
      replyToMessageId: replyToMessageId == null && nullToAbsent
          ? const Value.absent()
          : Value(replyToMessageId),
      editedAt: editedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(editedAt),
      isDeleted: Value(isDeleted),
      isPinned: Value(isPinned),
      ttlSeconds: Value(ttlSeconds),
      expiresAt: expiresAt == null && nullToAbsent
          ? const Value.absent()
          : Value(expiresAt),
      fileId:
          fileId == null && nullToAbsent ? const Value.absent() : Value(fileId),
    );
  }

  factory MessagesTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MessagesTableData(
      messageId: serializer.fromJson<String>(json['messageId']),
      roomId: serializer.fromJson<String>(json['roomId']),
      senderId: serializer.fromJson<String>(json['senderId']),
      senderName: serializer.fromJson<String>(json['senderName']),
      body: serializer.fromJson<String>(json['body']),
      messageType: serializer.fromJson<int>(json['messageType']),
      lamportTs: serializer.fromJson<int>(json['lamportTs']),
      sentAt: serializer.fromJson<DateTime>(json['sentAt']),
      deliveryState: serializer.fromJson<int>(json['deliveryState']),
      replyToMessageId: serializer.fromJson<String?>(json['replyToMessageId']),
      editedAt: serializer.fromJson<DateTime?>(json['editedAt']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      isPinned: serializer.fromJson<bool>(json['isPinned']),
      ttlSeconds: serializer.fromJson<int>(json['ttlSeconds']),
      expiresAt: serializer.fromJson<DateTime?>(json['expiresAt']),
      fileId: serializer.fromJson<String?>(json['fileId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'messageId': serializer.toJson<String>(messageId),
      'roomId': serializer.toJson<String>(roomId),
      'senderId': serializer.toJson<String>(senderId),
      'senderName': serializer.toJson<String>(senderName),
      'body': serializer.toJson<String>(body),
      'messageType': serializer.toJson<int>(messageType),
      'lamportTs': serializer.toJson<int>(lamportTs),
      'sentAt': serializer.toJson<DateTime>(sentAt),
      'deliveryState': serializer.toJson<int>(deliveryState),
      'replyToMessageId': serializer.toJson<String?>(replyToMessageId),
      'editedAt': serializer.toJson<DateTime?>(editedAt),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'isPinned': serializer.toJson<bool>(isPinned),
      'ttlSeconds': serializer.toJson<int>(ttlSeconds),
      'expiresAt': serializer.toJson<DateTime?>(expiresAt),
      'fileId': serializer.toJson<String?>(fileId),
    };
  }

  MessagesTableData copyWith(
          {String? messageId,
          String? roomId,
          String? senderId,
          String? senderName,
          String? body,
          int? messageType,
          int? lamportTs,
          DateTime? sentAt,
          int? deliveryState,
          Value<String?> replyToMessageId = const Value.absent(),
          Value<DateTime?> editedAt = const Value.absent(),
          bool? isDeleted,
          bool? isPinned,
          int? ttlSeconds,
          Value<DateTime?> expiresAt = const Value.absent(),
          Value<String?> fileId = const Value.absent()}) =>
      MessagesTableData(
        messageId: messageId ?? this.messageId,
        roomId: roomId ?? this.roomId,
        senderId: senderId ?? this.senderId,
        senderName: senderName ?? this.senderName,
        body: body ?? this.body,
        messageType: messageType ?? this.messageType,
        lamportTs: lamportTs ?? this.lamportTs,
        sentAt: sentAt ?? this.sentAt,
        deliveryState: deliveryState ?? this.deliveryState,
        replyToMessageId: replyToMessageId.present
            ? replyToMessageId.value
            : this.replyToMessageId,
        editedAt: editedAt.present ? editedAt.value : this.editedAt,
        isDeleted: isDeleted ?? this.isDeleted,
        isPinned: isPinned ?? this.isPinned,
        ttlSeconds: ttlSeconds ?? this.ttlSeconds,
        expiresAt: expiresAt.present ? expiresAt.value : this.expiresAt,
        fileId: fileId.present ? fileId.value : this.fileId,
      );
  MessagesTableData copyWithCompanion(MessagesTableCompanion data) {
    return MessagesTableData(
      messageId: data.messageId.present ? data.messageId.value : this.messageId,
      roomId: data.roomId.present ? data.roomId.value : this.roomId,
      senderId: data.senderId.present ? data.senderId.value : this.senderId,
      senderName:
          data.senderName.present ? data.senderName.value : this.senderName,
      body: data.body.present ? data.body.value : this.body,
      messageType:
          data.messageType.present ? data.messageType.value : this.messageType,
      lamportTs: data.lamportTs.present ? data.lamportTs.value : this.lamportTs,
      sentAt: data.sentAt.present ? data.sentAt.value : this.sentAt,
      deliveryState: data.deliveryState.present
          ? data.deliveryState.value
          : this.deliveryState,
      replyToMessageId: data.replyToMessageId.present
          ? data.replyToMessageId.value
          : this.replyToMessageId,
      editedAt: data.editedAt.present ? data.editedAt.value : this.editedAt,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      isPinned: data.isPinned.present ? data.isPinned.value : this.isPinned,
      ttlSeconds:
          data.ttlSeconds.present ? data.ttlSeconds.value : this.ttlSeconds,
      expiresAt: data.expiresAt.present ? data.expiresAt.value : this.expiresAt,
      fileId: data.fileId.present ? data.fileId.value : this.fileId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MessagesTableData(')
          ..write('messageId: $messageId, ')
          ..write('roomId: $roomId, ')
          ..write('senderId: $senderId, ')
          ..write('senderName: $senderName, ')
          ..write('body: $body, ')
          ..write('messageType: $messageType, ')
          ..write('lamportTs: $lamportTs, ')
          ..write('sentAt: $sentAt, ')
          ..write('deliveryState: $deliveryState, ')
          ..write('replyToMessageId: $replyToMessageId, ')
          ..write('editedAt: $editedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('isPinned: $isPinned, ')
          ..write('ttlSeconds: $ttlSeconds, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('fileId: $fileId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      messageId,
      roomId,
      senderId,
      senderName,
      body,
      messageType,
      lamportTs,
      sentAt,
      deliveryState,
      replyToMessageId,
      editedAt,
      isDeleted,
      isPinned,
      ttlSeconds,
      expiresAt,
      fileId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MessagesTableData &&
          other.messageId == this.messageId &&
          other.roomId == this.roomId &&
          other.senderId == this.senderId &&
          other.senderName == this.senderName &&
          other.body == this.body &&
          other.messageType == this.messageType &&
          other.lamportTs == this.lamportTs &&
          other.sentAt == this.sentAt &&
          other.deliveryState == this.deliveryState &&
          other.replyToMessageId == this.replyToMessageId &&
          other.editedAt == this.editedAt &&
          other.isDeleted == this.isDeleted &&
          other.isPinned == this.isPinned &&
          other.ttlSeconds == this.ttlSeconds &&
          other.expiresAt == this.expiresAt &&
          other.fileId == this.fileId);
}

class MessagesTableCompanion extends UpdateCompanion<MessagesTableData> {
  final Value<String> messageId;
  final Value<String> roomId;
  final Value<String> senderId;
  final Value<String> senderName;
  final Value<String> body;
  final Value<int> messageType;
  final Value<int> lamportTs;
  final Value<DateTime> sentAt;
  final Value<int> deliveryState;
  final Value<String?> replyToMessageId;
  final Value<DateTime?> editedAt;
  final Value<bool> isDeleted;
  final Value<bool> isPinned;
  final Value<int> ttlSeconds;
  final Value<DateTime?> expiresAt;
  final Value<String?> fileId;
  final Value<int> rowid;
  const MessagesTableCompanion({
    this.messageId = const Value.absent(),
    this.roomId = const Value.absent(),
    this.senderId = const Value.absent(),
    this.senderName = const Value.absent(),
    this.body = const Value.absent(),
    this.messageType = const Value.absent(),
    this.lamportTs = const Value.absent(),
    this.sentAt = const Value.absent(),
    this.deliveryState = const Value.absent(),
    this.replyToMessageId = const Value.absent(),
    this.editedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.isPinned = const Value.absent(),
    this.ttlSeconds = const Value.absent(),
    this.expiresAt = const Value.absent(),
    this.fileId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MessagesTableCompanion.insert({
    required String messageId,
    required String roomId,
    required String senderId,
    required String senderName,
    required String body,
    this.messageType = const Value.absent(),
    required int lamportTs,
    required DateTime sentAt,
    this.deliveryState = const Value.absent(),
    this.replyToMessageId = const Value.absent(),
    this.editedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.isPinned = const Value.absent(),
    this.ttlSeconds = const Value.absent(),
    this.expiresAt = const Value.absent(),
    this.fileId = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : messageId = Value(messageId),
        roomId = Value(roomId),
        senderId = Value(senderId),
        senderName = Value(senderName),
        body = Value(body),
        lamportTs = Value(lamportTs),
        sentAt = Value(sentAt);
  static Insertable<MessagesTableData> custom({
    Expression<String>? messageId,
    Expression<String>? roomId,
    Expression<String>? senderId,
    Expression<String>? senderName,
    Expression<String>? body,
    Expression<int>? messageType,
    Expression<int>? lamportTs,
    Expression<DateTime>? sentAt,
    Expression<int>? deliveryState,
    Expression<String>? replyToMessageId,
    Expression<DateTime>? editedAt,
    Expression<bool>? isDeleted,
    Expression<bool>? isPinned,
    Expression<int>? ttlSeconds,
    Expression<DateTime>? expiresAt,
    Expression<String>? fileId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (messageId != null) 'message_id': messageId,
      if (roomId != null) 'room_id': roomId,
      if (senderId != null) 'sender_id': senderId,
      if (senderName != null) 'sender_name': senderName,
      if (body != null) 'body': body,
      if (messageType != null) 'message_type': messageType,
      if (lamportTs != null) 'lamport_ts': lamportTs,
      if (sentAt != null) 'sent_at': sentAt,
      if (deliveryState != null) 'delivery_state': deliveryState,
      if (replyToMessageId != null) 'reply_to_message_id': replyToMessageId,
      if (editedAt != null) 'edited_at': editedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (isPinned != null) 'is_pinned': isPinned,
      if (ttlSeconds != null) 'ttl_seconds': ttlSeconds,
      if (expiresAt != null) 'expires_at': expiresAt,
      if (fileId != null) 'file_id': fileId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MessagesTableCompanion copyWith(
      {Value<String>? messageId,
      Value<String>? roomId,
      Value<String>? senderId,
      Value<String>? senderName,
      Value<String>? body,
      Value<int>? messageType,
      Value<int>? lamportTs,
      Value<DateTime>? sentAt,
      Value<int>? deliveryState,
      Value<String?>? replyToMessageId,
      Value<DateTime?>? editedAt,
      Value<bool>? isDeleted,
      Value<bool>? isPinned,
      Value<int>? ttlSeconds,
      Value<DateTime?>? expiresAt,
      Value<String?>? fileId,
      Value<int>? rowid}) {
    return MessagesTableCompanion(
      messageId: messageId ?? this.messageId,
      roomId: roomId ?? this.roomId,
      senderId: senderId ?? this.senderId,
      senderName: senderName ?? this.senderName,
      body: body ?? this.body,
      messageType: messageType ?? this.messageType,
      lamportTs: lamportTs ?? this.lamportTs,
      sentAt: sentAt ?? this.sentAt,
      deliveryState: deliveryState ?? this.deliveryState,
      replyToMessageId: replyToMessageId ?? this.replyToMessageId,
      editedAt: editedAt ?? this.editedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      isPinned: isPinned ?? this.isPinned,
      ttlSeconds: ttlSeconds ?? this.ttlSeconds,
      expiresAt: expiresAt ?? this.expiresAt,
      fileId: fileId ?? this.fileId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (messageId.present) {
      map['message_id'] = Variable<String>(messageId.value);
    }
    if (roomId.present) {
      map['room_id'] = Variable<String>(roomId.value);
    }
    if (senderId.present) {
      map['sender_id'] = Variable<String>(senderId.value);
    }
    if (senderName.present) {
      map['sender_name'] = Variable<String>(senderName.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (messageType.present) {
      map['message_type'] = Variable<int>(messageType.value);
    }
    if (lamportTs.present) {
      map['lamport_ts'] = Variable<int>(lamportTs.value);
    }
    if (sentAt.present) {
      map['sent_at'] = Variable<DateTime>(sentAt.value);
    }
    if (deliveryState.present) {
      map['delivery_state'] = Variable<int>(deliveryState.value);
    }
    if (replyToMessageId.present) {
      map['reply_to_message_id'] = Variable<String>(replyToMessageId.value);
    }
    if (editedAt.present) {
      map['edited_at'] = Variable<DateTime>(editedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (isPinned.present) {
      map['is_pinned'] = Variable<bool>(isPinned.value);
    }
    if (ttlSeconds.present) {
      map['ttl_seconds'] = Variable<int>(ttlSeconds.value);
    }
    if (expiresAt.present) {
      map['expires_at'] = Variable<DateTime>(expiresAt.value);
    }
    if (fileId.present) {
      map['file_id'] = Variable<String>(fileId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MessagesTableCompanion(')
          ..write('messageId: $messageId, ')
          ..write('roomId: $roomId, ')
          ..write('senderId: $senderId, ')
          ..write('senderName: $senderName, ')
          ..write('body: $body, ')
          ..write('messageType: $messageType, ')
          ..write('lamportTs: $lamportTs, ')
          ..write('sentAt: $sentAt, ')
          ..write('deliveryState: $deliveryState, ')
          ..write('replyToMessageId: $replyToMessageId, ')
          ..write('editedAt: $editedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('isPinned: $isPinned, ')
          ..write('ttlSeconds: $ttlSeconds, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('fileId: $fileId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReactionsTableTable extends ReactionsTable
    with TableInfo<$ReactionsTableTable, ReactionsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReactionsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _messageIdMeta =
      const VerificationMeta('messageId');
  @override
  late final GeneratedColumn<String> messageId = GeneratedColumn<String>(
      'message_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES messages_table (message_id) ON DELETE CASCADE'));
  static const VerificationMeta _senderIdMeta =
      const VerificationMeta('senderId');
  @override
  late final GeneratedColumn<String> senderId = GeneratedColumn<String>(
      'sender_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _emojiMeta = const VerificationMeta('emoji');
  @override
  late final GeneratedColumn<String> emoji = GeneratedColumn<String>(
      'emoji', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [messageId, senderId, emoji];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reactions_table';
  @override
  VerificationContext validateIntegrity(Insertable<ReactionsTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('message_id')) {
      context.handle(_messageIdMeta,
          messageId.isAcceptableOrUnknown(data['message_id']!, _messageIdMeta));
    } else if (isInserting) {
      context.missing(_messageIdMeta);
    }
    if (data.containsKey('sender_id')) {
      context.handle(_senderIdMeta,
          senderId.isAcceptableOrUnknown(data['sender_id']!, _senderIdMeta));
    } else if (isInserting) {
      context.missing(_senderIdMeta);
    }
    if (data.containsKey('emoji')) {
      context.handle(
          _emojiMeta, emoji.isAcceptableOrUnknown(data['emoji']!, _emojiMeta));
    } else if (isInserting) {
      context.missing(_emojiMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {messageId, senderId, emoji};
  @override
  ReactionsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReactionsTableData(
      messageId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}message_id'])!,
      senderId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sender_id'])!,
      emoji: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}emoji'])!,
    );
  }

  @override
  $ReactionsTableTable createAlias(String alias) {
    return $ReactionsTableTable(attachedDatabase, alias);
  }
}

class ReactionsTableData extends DataClass
    implements Insertable<ReactionsTableData> {
  final String messageId;
  final String senderId;
  final String emoji;
  const ReactionsTableData(
      {required this.messageId, required this.senderId, required this.emoji});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['message_id'] = Variable<String>(messageId);
    map['sender_id'] = Variable<String>(senderId);
    map['emoji'] = Variable<String>(emoji);
    return map;
  }

  ReactionsTableCompanion toCompanion(bool nullToAbsent) {
    return ReactionsTableCompanion(
      messageId: Value(messageId),
      senderId: Value(senderId),
      emoji: Value(emoji),
    );
  }

  factory ReactionsTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReactionsTableData(
      messageId: serializer.fromJson<String>(json['messageId']),
      senderId: serializer.fromJson<String>(json['senderId']),
      emoji: serializer.fromJson<String>(json['emoji']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'messageId': serializer.toJson<String>(messageId),
      'senderId': serializer.toJson<String>(senderId),
      'emoji': serializer.toJson<String>(emoji),
    };
  }

  ReactionsTableData copyWith(
          {String? messageId, String? senderId, String? emoji}) =>
      ReactionsTableData(
        messageId: messageId ?? this.messageId,
        senderId: senderId ?? this.senderId,
        emoji: emoji ?? this.emoji,
      );
  ReactionsTableData copyWithCompanion(ReactionsTableCompanion data) {
    return ReactionsTableData(
      messageId: data.messageId.present ? data.messageId.value : this.messageId,
      senderId: data.senderId.present ? data.senderId.value : this.senderId,
      emoji: data.emoji.present ? data.emoji.value : this.emoji,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReactionsTableData(')
          ..write('messageId: $messageId, ')
          ..write('senderId: $senderId, ')
          ..write('emoji: $emoji')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(messageId, senderId, emoji);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReactionsTableData &&
          other.messageId == this.messageId &&
          other.senderId == this.senderId &&
          other.emoji == this.emoji);
}

class ReactionsTableCompanion extends UpdateCompanion<ReactionsTableData> {
  final Value<String> messageId;
  final Value<String> senderId;
  final Value<String> emoji;
  final Value<int> rowid;
  const ReactionsTableCompanion({
    this.messageId = const Value.absent(),
    this.senderId = const Value.absent(),
    this.emoji = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReactionsTableCompanion.insert({
    required String messageId,
    required String senderId,
    required String emoji,
    this.rowid = const Value.absent(),
  })  : messageId = Value(messageId),
        senderId = Value(senderId),
        emoji = Value(emoji);
  static Insertable<ReactionsTableData> custom({
    Expression<String>? messageId,
    Expression<String>? senderId,
    Expression<String>? emoji,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (messageId != null) 'message_id': messageId,
      if (senderId != null) 'sender_id': senderId,
      if (emoji != null) 'emoji': emoji,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReactionsTableCompanion copyWith(
      {Value<String>? messageId,
      Value<String>? senderId,
      Value<String>? emoji,
      Value<int>? rowid}) {
    return ReactionsTableCompanion(
      messageId: messageId ?? this.messageId,
      senderId: senderId ?? this.senderId,
      emoji: emoji ?? this.emoji,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (messageId.present) {
      map['message_id'] = Variable<String>(messageId.value);
    }
    if (senderId.present) {
      map['sender_id'] = Variable<String>(senderId.value);
    }
    if (emoji.present) {
      map['emoji'] = Variable<String>(emoji.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReactionsTableCompanion(')
          ..write('messageId: $messageId, ')
          ..write('senderId: $senderId, ')
          ..write('emoji: $emoji, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FileTransfersTableTable extends FileTransfersTable
    with TableInfo<$FileTransfersTableTable, FileTransfersTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FileTransfersTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _fileIdMeta = const VerificationMeta('fileId');
  @override
  late final GeneratedColumn<String> fileId = GeneratedColumn<String>(
      'file_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _roomIdMeta = const VerificationMeta('roomId');
  @override
  late final GeneratedColumn<String> roomId = GeneratedColumn<String>(
      'room_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES rooms_table (room_id) ON DELETE CASCADE'));
  static const VerificationMeta _senderIdMeta =
      const VerificationMeta('senderId');
  @override
  late final GeneratedColumn<String> senderId = GeneratedColumn<String>(
      'sender_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _fileNameMeta =
      const VerificationMeta('fileName');
  @override
  late final GeneratedColumn<String> fileName = GeneratedColumn<String>(
      'file_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _mimeTypeMeta =
      const VerificationMeta('mimeType');
  @override
  late final GeneratedColumn<String> mimeType = GeneratedColumn<String>(
      'mime_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _totalBytesMeta =
      const VerificationMeta('totalBytes');
  @override
  late final GeneratedColumn<int> totalBytes = GeneratedColumn<int>(
      'total_bytes', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _chunkSizeMeta =
      const VerificationMeta('chunkSize');
  @override
  late final GeneratedColumn<int> chunkSize = GeneratedColumn<int>(
      'chunk_size', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _totalChunksMeta =
      const VerificationMeta('totalChunks');
  @override
  late final GeneratedColumn<int> totalChunks = GeneratedColumn<int>(
      'total_chunks', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _completedChunksMeta =
      const VerificationMeta('completedChunks');
  @override
  late final GeneratedColumn<int> completedChunks = GeneratedColumn<int>(
      'completed_chunks', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _sha256DigestMeta =
      const VerificationMeta('sha256Digest');
  @override
  late final GeneratedColumn<Uint8List> sha256Digest =
      GeneratedColumn<Uint8List>('sha256_digest', aliasedName, false,
          type: DriftSqlType.blob, requiredDuringInsert: true);
  static const VerificationMeta _localPathMeta =
      const VerificationMeta('localPath');
  @override
  late final GeneratedColumn<String> localPath = GeneratedColumn<String>(
      'local_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<int> status = GeneratedColumn<int>(
      'status', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        fileId,
        roomId,
        senderId,
        fileName,
        mimeType,
        totalBytes,
        chunkSize,
        totalChunks,
        completedChunks,
        sha256Digest,
        localPath,
        status,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'file_transfers_table';
  @override
  VerificationContext validateIntegrity(
      Insertable<FileTransfersTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('file_id')) {
      context.handle(_fileIdMeta,
          fileId.isAcceptableOrUnknown(data['file_id']!, _fileIdMeta));
    } else if (isInserting) {
      context.missing(_fileIdMeta);
    }
    if (data.containsKey('room_id')) {
      context.handle(_roomIdMeta,
          roomId.isAcceptableOrUnknown(data['room_id']!, _roomIdMeta));
    } else if (isInserting) {
      context.missing(_roomIdMeta);
    }
    if (data.containsKey('sender_id')) {
      context.handle(_senderIdMeta,
          senderId.isAcceptableOrUnknown(data['sender_id']!, _senderIdMeta));
    } else if (isInserting) {
      context.missing(_senderIdMeta);
    }
    if (data.containsKey('file_name')) {
      context.handle(_fileNameMeta,
          fileName.isAcceptableOrUnknown(data['file_name']!, _fileNameMeta));
    } else if (isInserting) {
      context.missing(_fileNameMeta);
    }
    if (data.containsKey('mime_type')) {
      context.handle(_mimeTypeMeta,
          mimeType.isAcceptableOrUnknown(data['mime_type']!, _mimeTypeMeta));
    } else if (isInserting) {
      context.missing(_mimeTypeMeta);
    }
    if (data.containsKey('total_bytes')) {
      context.handle(
          _totalBytesMeta,
          totalBytes.isAcceptableOrUnknown(
              data['total_bytes']!, _totalBytesMeta));
    } else if (isInserting) {
      context.missing(_totalBytesMeta);
    }
    if (data.containsKey('chunk_size')) {
      context.handle(_chunkSizeMeta,
          chunkSize.isAcceptableOrUnknown(data['chunk_size']!, _chunkSizeMeta));
    } else if (isInserting) {
      context.missing(_chunkSizeMeta);
    }
    if (data.containsKey('total_chunks')) {
      context.handle(
          _totalChunksMeta,
          totalChunks.isAcceptableOrUnknown(
              data['total_chunks']!, _totalChunksMeta));
    } else if (isInserting) {
      context.missing(_totalChunksMeta);
    }
    if (data.containsKey('completed_chunks')) {
      context.handle(
          _completedChunksMeta,
          completedChunks.isAcceptableOrUnknown(
              data['completed_chunks']!, _completedChunksMeta));
    }
    if (data.containsKey('sha256_digest')) {
      context.handle(
          _sha256DigestMeta,
          sha256Digest.isAcceptableOrUnknown(
              data['sha256_digest']!, _sha256DigestMeta));
    } else if (isInserting) {
      context.missing(_sha256DigestMeta);
    }
    if (data.containsKey('local_path')) {
      context.handle(_localPathMeta,
          localPath.isAcceptableOrUnknown(data['local_path']!, _localPathMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {fileId};
  @override
  FileTransfersTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FileTransfersTableData(
      fileId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}file_id'])!,
      roomId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}room_id'])!,
      senderId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sender_id'])!,
      fileName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}file_name'])!,
      mimeType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}mime_type'])!,
      totalBytes: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}total_bytes'])!,
      chunkSize: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}chunk_size'])!,
      totalChunks: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}total_chunks'])!,
      completedChunks: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}completed_chunks'])!,
      sha256Digest: attachedDatabase.typeMapping
          .read(DriftSqlType.blob, data['${effectivePrefix}sha256_digest'])!,
      localPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}local_path']),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}status'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $FileTransfersTableTable createAlias(String alias) {
    return $FileTransfersTableTable(attachedDatabase, alias);
  }
}

class FileTransfersTableData extends DataClass
    implements Insertable<FileTransfersTableData> {
  final String fileId;
  final String roomId;
  final String senderId;
  final String fileName;
  final String mimeType;
  final int totalBytes;
  final int chunkSize;
  final int totalChunks;
  final int completedChunks;
  final Uint8List sha256Digest;
  final String? localPath;
  final int status;
  final DateTime createdAt;
  const FileTransfersTableData(
      {required this.fileId,
      required this.roomId,
      required this.senderId,
      required this.fileName,
      required this.mimeType,
      required this.totalBytes,
      required this.chunkSize,
      required this.totalChunks,
      required this.completedChunks,
      required this.sha256Digest,
      this.localPath,
      required this.status,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['file_id'] = Variable<String>(fileId);
    map['room_id'] = Variable<String>(roomId);
    map['sender_id'] = Variable<String>(senderId);
    map['file_name'] = Variable<String>(fileName);
    map['mime_type'] = Variable<String>(mimeType);
    map['total_bytes'] = Variable<int>(totalBytes);
    map['chunk_size'] = Variable<int>(chunkSize);
    map['total_chunks'] = Variable<int>(totalChunks);
    map['completed_chunks'] = Variable<int>(completedChunks);
    map['sha256_digest'] = Variable<Uint8List>(sha256Digest);
    if (!nullToAbsent || localPath != null) {
      map['local_path'] = Variable<String>(localPath);
    }
    map['status'] = Variable<int>(status);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  FileTransfersTableCompanion toCompanion(bool nullToAbsent) {
    return FileTransfersTableCompanion(
      fileId: Value(fileId),
      roomId: Value(roomId),
      senderId: Value(senderId),
      fileName: Value(fileName),
      mimeType: Value(mimeType),
      totalBytes: Value(totalBytes),
      chunkSize: Value(chunkSize),
      totalChunks: Value(totalChunks),
      completedChunks: Value(completedChunks),
      sha256Digest: Value(sha256Digest),
      localPath: localPath == null && nullToAbsent
          ? const Value.absent()
          : Value(localPath),
      status: Value(status),
      createdAt: Value(createdAt),
    );
  }

  factory FileTransfersTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FileTransfersTableData(
      fileId: serializer.fromJson<String>(json['fileId']),
      roomId: serializer.fromJson<String>(json['roomId']),
      senderId: serializer.fromJson<String>(json['senderId']),
      fileName: serializer.fromJson<String>(json['fileName']),
      mimeType: serializer.fromJson<String>(json['mimeType']),
      totalBytes: serializer.fromJson<int>(json['totalBytes']),
      chunkSize: serializer.fromJson<int>(json['chunkSize']),
      totalChunks: serializer.fromJson<int>(json['totalChunks']),
      completedChunks: serializer.fromJson<int>(json['completedChunks']),
      sha256Digest: serializer.fromJson<Uint8List>(json['sha256Digest']),
      localPath: serializer.fromJson<String?>(json['localPath']),
      status: serializer.fromJson<int>(json['status']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'fileId': serializer.toJson<String>(fileId),
      'roomId': serializer.toJson<String>(roomId),
      'senderId': serializer.toJson<String>(senderId),
      'fileName': serializer.toJson<String>(fileName),
      'mimeType': serializer.toJson<String>(mimeType),
      'totalBytes': serializer.toJson<int>(totalBytes),
      'chunkSize': serializer.toJson<int>(chunkSize),
      'totalChunks': serializer.toJson<int>(totalChunks),
      'completedChunks': serializer.toJson<int>(completedChunks),
      'sha256Digest': serializer.toJson<Uint8List>(sha256Digest),
      'localPath': serializer.toJson<String?>(localPath),
      'status': serializer.toJson<int>(status),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  FileTransfersTableData copyWith(
          {String? fileId,
          String? roomId,
          String? senderId,
          String? fileName,
          String? mimeType,
          int? totalBytes,
          int? chunkSize,
          int? totalChunks,
          int? completedChunks,
          Uint8List? sha256Digest,
          Value<String?> localPath = const Value.absent(),
          int? status,
          DateTime? createdAt}) =>
      FileTransfersTableData(
        fileId: fileId ?? this.fileId,
        roomId: roomId ?? this.roomId,
        senderId: senderId ?? this.senderId,
        fileName: fileName ?? this.fileName,
        mimeType: mimeType ?? this.mimeType,
        totalBytes: totalBytes ?? this.totalBytes,
        chunkSize: chunkSize ?? this.chunkSize,
        totalChunks: totalChunks ?? this.totalChunks,
        completedChunks: completedChunks ?? this.completedChunks,
        sha256Digest: sha256Digest ?? this.sha256Digest,
        localPath: localPath.present ? localPath.value : this.localPath,
        status: status ?? this.status,
        createdAt: createdAt ?? this.createdAt,
      );
  FileTransfersTableData copyWithCompanion(FileTransfersTableCompanion data) {
    return FileTransfersTableData(
      fileId: data.fileId.present ? data.fileId.value : this.fileId,
      roomId: data.roomId.present ? data.roomId.value : this.roomId,
      senderId: data.senderId.present ? data.senderId.value : this.senderId,
      fileName: data.fileName.present ? data.fileName.value : this.fileName,
      mimeType: data.mimeType.present ? data.mimeType.value : this.mimeType,
      totalBytes:
          data.totalBytes.present ? data.totalBytes.value : this.totalBytes,
      chunkSize: data.chunkSize.present ? data.chunkSize.value : this.chunkSize,
      totalChunks:
          data.totalChunks.present ? data.totalChunks.value : this.totalChunks,
      completedChunks: data.completedChunks.present
          ? data.completedChunks.value
          : this.completedChunks,
      sha256Digest: data.sha256Digest.present
          ? data.sha256Digest.value
          : this.sha256Digest,
      localPath: data.localPath.present ? data.localPath.value : this.localPath,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FileTransfersTableData(')
          ..write('fileId: $fileId, ')
          ..write('roomId: $roomId, ')
          ..write('senderId: $senderId, ')
          ..write('fileName: $fileName, ')
          ..write('mimeType: $mimeType, ')
          ..write('totalBytes: $totalBytes, ')
          ..write('chunkSize: $chunkSize, ')
          ..write('totalChunks: $totalChunks, ')
          ..write('completedChunks: $completedChunks, ')
          ..write('sha256Digest: $sha256Digest, ')
          ..write('localPath: $localPath, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      fileId,
      roomId,
      senderId,
      fileName,
      mimeType,
      totalBytes,
      chunkSize,
      totalChunks,
      completedChunks,
      $driftBlobEquality.hash(sha256Digest),
      localPath,
      status,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FileTransfersTableData &&
          other.fileId == this.fileId &&
          other.roomId == this.roomId &&
          other.senderId == this.senderId &&
          other.fileName == this.fileName &&
          other.mimeType == this.mimeType &&
          other.totalBytes == this.totalBytes &&
          other.chunkSize == this.chunkSize &&
          other.totalChunks == this.totalChunks &&
          other.completedChunks == this.completedChunks &&
          $driftBlobEquality.equals(other.sha256Digest, this.sha256Digest) &&
          other.localPath == this.localPath &&
          other.status == this.status &&
          other.createdAt == this.createdAt);
}

class FileTransfersTableCompanion
    extends UpdateCompanion<FileTransfersTableData> {
  final Value<String> fileId;
  final Value<String> roomId;
  final Value<String> senderId;
  final Value<String> fileName;
  final Value<String> mimeType;
  final Value<int> totalBytes;
  final Value<int> chunkSize;
  final Value<int> totalChunks;
  final Value<int> completedChunks;
  final Value<Uint8List> sha256Digest;
  final Value<String?> localPath;
  final Value<int> status;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const FileTransfersTableCompanion({
    this.fileId = const Value.absent(),
    this.roomId = const Value.absent(),
    this.senderId = const Value.absent(),
    this.fileName = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.totalBytes = const Value.absent(),
    this.chunkSize = const Value.absent(),
    this.totalChunks = const Value.absent(),
    this.completedChunks = const Value.absent(),
    this.sha256Digest = const Value.absent(),
    this.localPath = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FileTransfersTableCompanion.insert({
    required String fileId,
    required String roomId,
    required String senderId,
    required String fileName,
    required String mimeType,
    required int totalBytes,
    required int chunkSize,
    required int totalChunks,
    this.completedChunks = const Value.absent(),
    required Uint8List sha256Digest,
    this.localPath = const Value.absent(),
    this.status = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : fileId = Value(fileId),
        roomId = Value(roomId),
        senderId = Value(senderId),
        fileName = Value(fileName),
        mimeType = Value(mimeType),
        totalBytes = Value(totalBytes),
        chunkSize = Value(chunkSize),
        totalChunks = Value(totalChunks),
        sha256Digest = Value(sha256Digest),
        createdAt = Value(createdAt);
  static Insertable<FileTransfersTableData> custom({
    Expression<String>? fileId,
    Expression<String>? roomId,
    Expression<String>? senderId,
    Expression<String>? fileName,
    Expression<String>? mimeType,
    Expression<int>? totalBytes,
    Expression<int>? chunkSize,
    Expression<int>? totalChunks,
    Expression<int>? completedChunks,
    Expression<Uint8List>? sha256Digest,
    Expression<String>? localPath,
    Expression<int>? status,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (fileId != null) 'file_id': fileId,
      if (roomId != null) 'room_id': roomId,
      if (senderId != null) 'sender_id': senderId,
      if (fileName != null) 'file_name': fileName,
      if (mimeType != null) 'mime_type': mimeType,
      if (totalBytes != null) 'total_bytes': totalBytes,
      if (chunkSize != null) 'chunk_size': chunkSize,
      if (totalChunks != null) 'total_chunks': totalChunks,
      if (completedChunks != null) 'completed_chunks': completedChunks,
      if (sha256Digest != null) 'sha256_digest': sha256Digest,
      if (localPath != null) 'local_path': localPath,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FileTransfersTableCompanion copyWith(
      {Value<String>? fileId,
      Value<String>? roomId,
      Value<String>? senderId,
      Value<String>? fileName,
      Value<String>? mimeType,
      Value<int>? totalBytes,
      Value<int>? chunkSize,
      Value<int>? totalChunks,
      Value<int>? completedChunks,
      Value<Uint8List>? sha256Digest,
      Value<String?>? localPath,
      Value<int>? status,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return FileTransfersTableCompanion(
      fileId: fileId ?? this.fileId,
      roomId: roomId ?? this.roomId,
      senderId: senderId ?? this.senderId,
      fileName: fileName ?? this.fileName,
      mimeType: mimeType ?? this.mimeType,
      totalBytes: totalBytes ?? this.totalBytes,
      chunkSize: chunkSize ?? this.chunkSize,
      totalChunks: totalChunks ?? this.totalChunks,
      completedChunks: completedChunks ?? this.completedChunks,
      sha256Digest: sha256Digest ?? this.sha256Digest,
      localPath: localPath ?? this.localPath,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (fileId.present) {
      map['file_id'] = Variable<String>(fileId.value);
    }
    if (roomId.present) {
      map['room_id'] = Variable<String>(roomId.value);
    }
    if (senderId.present) {
      map['sender_id'] = Variable<String>(senderId.value);
    }
    if (fileName.present) {
      map['file_name'] = Variable<String>(fileName.value);
    }
    if (mimeType.present) {
      map['mime_type'] = Variable<String>(mimeType.value);
    }
    if (totalBytes.present) {
      map['total_bytes'] = Variable<int>(totalBytes.value);
    }
    if (chunkSize.present) {
      map['chunk_size'] = Variable<int>(chunkSize.value);
    }
    if (totalChunks.present) {
      map['total_chunks'] = Variable<int>(totalChunks.value);
    }
    if (completedChunks.present) {
      map['completed_chunks'] = Variable<int>(completedChunks.value);
    }
    if (sha256Digest.present) {
      map['sha256_digest'] = Variable<Uint8List>(sha256Digest.value);
    }
    if (localPath.present) {
      map['local_path'] = Variable<String>(localPath.value);
    }
    if (status.present) {
      map['status'] = Variable<int>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FileTransfersTableCompanion(')
          ..write('fileId: $fileId, ')
          ..write('roomId: $roomId, ')
          ..write('senderId: $senderId, ')
          ..write('fileName: $fileName, ')
          ..write('mimeType: $mimeType, ')
          ..write('totalBytes: $totalBytes, ')
          ..write('chunkSize: $chunkSize, ')
          ..write('totalChunks: $totalChunks, ')
          ..write('completedChunks: $completedChunks, ')
          ..write('sha256Digest: $sha256Digest, ')
          ..write('localPath: $localPath, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $PeersTableTable peersTable = $PeersTableTable(this);
  late final $RoomsTableTable roomsTable = $RoomsTableTable(this);
  late final $MessagesTableTable messagesTable = $MessagesTableTable(this);
  late final $ReactionsTableTable reactionsTable = $ReactionsTableTable(this);
  late final $FileTransfersTableTable fileTransfersTable =
      $FileTransfersTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        peersTable,
        roomsTable,
        messagesTable,
        reactionsTable,
        fileTransfersTable
      ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules(
        [
          WritePropagation(
            on: TableUpdateQuery.onTableName('rooms_table',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('messages_table', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('messages_table',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('reactions_table', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('rooms_table',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('file_transfers_table', kind: UpdateKind.delete),
            ],
          ),
        ],
      );
}

typedef $$PeersTableTableCreateCompanionBuilder = PeersTableCompanion Function({
  required String peerId,
  required String displayName,
  required int avatarColor,
  required Uint8List ed25519PublicKey,
  required String fingerprint,
  Value<int> trustStatus,
  required DateTime lastSeenAt,
  Value<int> rowid,
});
typedef $$PeersTableTableUpdateCompanionBuilder = PeersTableCompanion Function({
  Value<String> peerId,
  Value<String> displayName,
  Value<int> avatarColor,
  Value<Uint8List> ed25519PublicKey,
  Value<String> fingerprint,
  Value<int> trustStatus,
  Value<DateTime> lastSeenAt,
  Value<int> rowid,
});

class $$PeersTableTableFilterComposer
    extends Composer<_$AppDatabase, $PeersTableTable> {
  $$PeersTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get peerId => $composableBuilder(
      column: $table.peerId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get displayName => $composableBuilder(
      column: $table.displayName, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get avatarColor => $composableBuilder(
      column: $table.avatarColor, builder: (column) => ColumnFilters(column));

  ColumnFilters<Uint8List> get ed25519PublicKey => $composableBuilder(
      column: $table.ed25519PublicKey,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fingerprint => $composableBuilder(
      column: $table.fingerprint, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get trustStatus => $composableBuilder(
      column: $table.trustStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastSeenAt => $composableBuilder(
      column: $table.lastSeenAt, builder: (column) => ColumnFilters(column));
}

class $$PeersTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PeersTableTable> {
  $$PeersTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get peerId => $composableBuilder(
      column: $table.peerId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get displayName => $composableBuilder(
      column: $table.displayName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get avatarColor => $composableBuilder(
      column: $table.avatarColor, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<Uint8List> get ed25519PublicKey => $composableBuilder(
      column: $table.ed25519PublicKey,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fingerprint => $composableBuilder(
      column: $table.fingerprint, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get trustStatus => $composableBuilder(
      column: $table.trustStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastSeenAt => $composableBuilder(
      column: $table.lastSeenAt, builder: (column) => ColumnOrderings(column));
}

class $$PeersTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PeersTableTable> {
  $$PeersTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get peerId =>
      $composableBuilder(column: $table.peerId, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
      column: $table.displayName, builder: (column) => column);

  GeneratedColumn<int> get avatarColor => $composableBuilder(
      column: $table.avatarColor, builder: (column) => column);

  GeneratedColumn<Uint8List> get ed25519PublicKey => $composableBuilder(
      column: $table.ed25519PublicKey, builder: (column) => column);

  GeneratedColumn<String> get fingerprint => $composableBuilder(
      column: $table.fingerprint, builder: (column) => column);

  GeneratedColumn<int> get trustStatus => $composableBuilder(
      column: $table.trustStatus, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSeenAt => $composableBuilder(
      column: $table.lastSeenAt, builder: (column) => column);
}

class $$PeersTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PeersTableTable,
    PeersTableData,
    $$PeersTableTableFilterComposer,
    $$PeersTableTableOrderingComposer,
    $$PeersTableTableAnnotationComposer,
    $$PeersTableTableCreateCompanionBuilder,
    $$PeersTableTableUpdateCompanionBuilder,
    (
      PeersTableData,
      BaseReferences<_$AppDatabase, $PeersTableTable, PeersTableData>
    ),
    PeersTableData,
    PrefetchHooks Function()> {
  $$PeersTableTableTableManager(_$AppDatabase db, $PeersTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PeersTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PeersTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PeersTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> peerId = const Value.absent(),
            Value<String> displayName = const Value.absent(),
            Value<int> avatarColor = const Value.absent(),
            Value<Uint8List> ed25519PublicKey = const Value.absent(),
            Value<String> fingerprint = const Value.absent(),
            Value<int> trustStatus = const Value.absent(),
            Value<DateTime> lastSeenAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PeersTableCompanion(
            peerId: peerId,
            displayName: displayName,
            avatarColor: avatarColor,
            ed25519PublicKey: ed25519PublicKey,
            fingerprint: fingerprint,
            trustStatus: trustStatus,
            lastSeenAt: lastSeenAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String peerId,
            required String displayName,
            required int avatarColor,
            required Uint8List ed25519PublicKey,
            required String fingerprint,
            Value<int> trustStatus = const Value.absent(),
            required DateTime lastSeenAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              PeersTableCompanion.insert(
            peerId: peerId,
            displayName: displayName,
            avatarColor: avatarColor,
            ed25519PublicKey: ed25519PublicKey,
            fingerprint: fingerprint,
            trustStatus: trustStatus,
            lastSeenAt: lastSeenAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$PeersTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PeersTableTable,
    PeersTableData,
    $$PeersTableTableFilterComposer,
    $$PeersTableTableOrderingComposer,
    $$PeersTableTableAnnotationComposer,
    $$PeersTableTableCreateCompanionBuilder,
    $$PeersTableTableUpdateCompanionBuilder,
    (
      PeersTableData,
      BaseReferences<_$AppDatabase, $PeersTableTable, PeersTableData>
    ),
    PeersTableData,
    PrefetchHooks Function()>;
typedef $$RoomsTableTableCreateCompanionBuilder = RoomsTableCompanion Function({
  required String roomId,
  required String name,
  required int roomType,
  Value<bool> isHost,
  required String hostPeerId,
  Value<int> defaultTtlSeconds,
  Value<bool> isPassphraseProtected,
  Value<int> unreadCount,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$RoomsTableTableUpdateCompanionBuilder = RoomsTableCompanion Function({
  Value<String> roomId,
  Value<String> name,
  Value<int> roomType,
  Value<bool> isHost,
  Value<String> hostPeerId,
  Value<int> defaultTtlSeconds,
  Value<bool> isPassphraseProtected,
  Value<int> unreadCount,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

final class $$RoomsTableTableReferences
    extends BaseReferences<_$AppDatabase, $RoomsTableTable, RoomsTableData> {
  $$RoomsTableTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$MessagesTableTable, List<MessagesTableData>>
      _messagesTableRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.messagesTable,
              aliasName: $_aliasNameGenerator(
                  db.roomsTable.roomId, db.messagesTable.roomId));

  $$MessagesTableTableProcessedTableManager get messagesTableRefs {
    final manager = $$MessagesTableTableTableManager($_db, $_db.messagesTable)
        .filter((f) => f.roomId.roomId($_item.roomId));

    final cache = $_typedResult.readTableOrNull(_messagesTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$FileTransfersTableTable,
      List<FileTransfersTableData>> _fileTransfersTableRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.fileTransfersTable,
          aliasName: $_aliasNameGenerator(
              db.roomsTable.roomId, db.fileTransfersTable.roomId));

  $$FileTransfersTableTableProcessedTableManager get fileTransfersTableRefs {
    final manager =
        $$FileTransfersTableTableTableManager($_db, $_db.fileTransfersTable)
            .filter((f) => f.roomId.roomId($_item.roomId));

    final cache =
        $_typedResult.readTableOrNull(_fileTransfersTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$RoomsTableTableFilterComposer
    extends Composer<_$AppDatabase, $RoomsTableTable> {
  $$RoomsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get roomId => $composableBuilder(
      column: $table.roomId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get roomType => $composableBuilder(
      column: $table.roomType, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isHost => $composableBuilder(
      column: $table.isHost, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get hostPeerId => $composableBuilder(
      column: $table.hostPeerId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get defaultTtlSeconds => $composableBuilder(
      column: $table.defaultTtlSeconds,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isPassphraseProtected => $composableBuilder(
      column: $table.isPassphraseProtected,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get unreadCount => $composableBuilder(
      column: $table.unreadCount, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  Expression<bool> messagesTableRefs(
      Expression<bool> Function($$MessagesTableTableFilterComposer f) f) {
    final $$MessagesTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.roomId,
        referencedTable: $db.messagesTable,
        getReferencedColumn: (t) => t.roomId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MessagesTableTableFilterComposer(
              $db: $db,
              $table: $db.messagesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> fileTransfersTableRefs(
      Expression<bool> Function($$FileTransfersTableTableFilterComposer f) f) {
    final $$FileTransfersTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.roomId,
        referencedTable: $db.fileTransfersTable,
        getReferencedColumn: (t) => t.roomId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FileTransfersTableTableFilterComposer(
              $db: $db,
              $table: $db.fileTransfersTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$RoomsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $RoomsTableTable> {
  $$RoomsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get roomId => $composableBuilder(
      column: $table.roomId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get roomType => $composableBuilder(
      column: $table.roomType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isHost => $composableBuilder(
      column: $table.isHost, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get hostPeerId => $composableBuilder(
      column: $table.hostPeerId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get defaultTtlSeconds => $composableBuilder(
      column: $table.defaultTtlSeconds,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isPassphraseProtected => $composableBuilder(
      column: $table.isPassphraseProtected,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get unreadCount => $composableBuilder(
      column: $table.unreadCount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$RoomsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $RoomsTableTable> {
  $$RoomsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get roomId =>
      $composableBuilder(column: $table.roomId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get roomType =>
      $composableBuilder(column: $table.roomType, builder: (column) => column);

  GeneratedColumn<bool> get isHost =>
      $composableBuilder(column: $table.isHost, builder: (column) => column);

  GeneratedColumn<String> get hostPeerId => $composableBuilder(
      column: $table.hostPeerId, builder: (column) => column);

  GeneratedColumn<int> get defaultTtlSeconds => $composableBuilder(
      column: $table.defaultTtlSeconds, builder: (column) => column);

  GeneratedColumn<bool> get isPassphraseProtected => $composableBuilder(
      column: $table.isPassphraseProtected, builder: (column) => column);

  GeneratedColumn<int> get unreadCount => $composableBuilder(
      column: $table.unreadCount, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> messagesTableRefs<T extends Object>(
      Expression<T> Function($$MessagesTableTableAnnotationComposer a) f) {
    final $$MessagesTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.roomId,
        referencedTable: $db.messagesTable,
        getReferencedColumn: (t) => t.roomId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MessagesTableTableAnnotationComposer(
              $db: $db,
              $table: $db.messagesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> fileTransfersTableRefs<T extends Object>(
      Expression<T> Function($$FileTransfersTableTableAnnotationComposer a) f) {
    final $$FileTransfersTableTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.roomId,
            referencedTable: $db.fileTransfersTable,
            getReferencedColumn: (t) => t.roomId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$FileTransfersTableTableAnnotationComposer(
                  $db: $db,
                  $table: $db.fileTransfersTable,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$RoomsTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $RoomsTableTable,
    RoomsTableData,
    $$RoomsTableTableFilterComposer,
    $$RoomsTableTableOrderingComposer,
    $$RoomsTableTableAnnotationComposer,
    $$RoomsTableTableCreateCompanionBuilder,
    $$RoomsTableTableUpdateCompanionBuilder,
    (RoomsTableData, $$RoomsTableTableReferences),
    RoomsTableData,
    PrefetchHooks Function(
        {bool messagesTableRefs, bool fileTransfersTableRefs})> {
  $$RoomsTableTableTableManager(_$AppDatabase db, $RoomsTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RoomsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RoomsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RoomsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> roomId = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> roomType = const Value.absent(),
            Value<bool> isHost = const Value.absent(),
            Value<String> hostPeerId = const Value.absent(),
            Value<int> defaultTtlSeconds = const Value.absent(),
            Value<bool> isPassphraseProtected = const Value.absent(),
            Value<int> unreadCount = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              RoomsTableCompanion(
            roomId: roomId,
            name: name,
            roomType: roomType,
            isHost: isHost,
            hostPeerId: hostPeerId,
            defaultTtlSeconds: defaultTtlSeconds,
            isPassphraseProtected: isPassphraseProtected,
            unreadCount: unreadCount,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String roomId,
            required String name,
            required int roomType,
            Value<bool> isHost = const Value.absent(),
            required String hostPeerId,
            Value<int> defaultTtlSeconds = const Value.absent(),
            Value<bool> isPassphraseProtected = const Value.absent(),
            Value<int> unreadCount = const Value.absent(),
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              RoomsTableCompanion.insert(
            roomId: roomId,
            name: name,
            roomType: roomType,
            isHost: isHost,
            hostPeerId: hostPeerId,
            defaultTtlSeconds: defaultTtlSeconds,
            isPassphraseProtected: isPassphraseProtected,
            unreadCount: unreadCount,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$RoomsTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {messagesTableRefs = false, fileTransfersTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (messagesTableRefs) db.messagesTable,
                if (fileTransfersTableRefs) db.fileTransfersTable
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (messagesTableRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$RoomsTableTableReferences
                            ._messagesTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$RoomsTableTableReferences(db, table, p0)
                                .messagesTableRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.roomId == item.roomId),
                        typedResults: items),
                  if (fileTransfersTableRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$RoomsTableTableReferences
                            ._fileTransfersTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$RoomsTableTableReferences(db, table, p0)
                                .fileTransfersTableRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.roomId == item.roomId),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$RoomsTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $RoomsTableTable,
    RoomsTableData,
    $$RoomsTableTableFilterComposer,
    $$RoomsTableTableOrderingComposer,
    $$RoomsTableTableAnnotationComposer,
    $$RoomsTableTableCreateCompanionBuilder,
    $$RoomsTableTableUpdateCompanionBuilder,
    (RoomsTableData, $$RoomsTableTableReferences),
    RoomsTableData,
    PrefetchHooks Function(
        {bool messagesTableRefs, bool fileTransfersTableRefs})>;
typedef $$MessagesTableTableCreateCompanionBuilder = MessagesTableCompanion
    Function({
  required String messageId,
  required String roomId,
  required String senderId,
  required String senderName,
  required String body,
  Value<int> messageType,
  required int lamportTs,
  required DateTime sentAt,
  Value<int> deliveryState,
  Value<String?> replyToMessageId,
  Value<DateTime?> editedAt,
  Value<bool> isDeleted,
  Value<bool> isPinned,
  Value<int> ttlSeconds,
  Value<DateTime?> expiresAt,
  Value<String?> fileId,
  Value<int> rowid,
});
typedef $$MessagesTableTableUpdateCompanionBuilder = MessagesTableCompanion
    Function({
  Value<String> messageId,
  Value<String> roomId,
  Value<String> senderId,
  Value<String> senderName,
  Value<String> body,
  Value<int> messageType,
  Value<int> lamportTs,
  Value<DateTime> sentAt,
  Value<int> deliveryState,
  Value<String?> replyToMessageId,
  Value<DateTime?> editedAt,
  Value<bool> isDeleted,
  Value<bool> isPinned,
  Value<int> ttlSeconds,
  Value<DateTime?> expiresAt,
  Value<String?> fileId,
  Value<int> rowid,
});

final class $$MessagesTableTableReferences extends BaseReferences<_$AppDatabase,
    $MessagesTableTable, MessagesTableData> {
  $$MessagesTableTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $RoomsTableTable _roomIdTable(_$AppDatabase db) =>
      db.roomsTable.createAlias(
          $_aliasNameGenerator(db.messagesTable.roomId, db.roomsTable.roomId));

  $$RoomsTableTableProcessedTableManager get roomId {
    final manager = $$RoomsTableTableTableManager($_db, $_db.roomsTable)
        .filter((f) => f.roomId($_item.roomId));
    final item = $_typedResult.readTableOrNull(_roomIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$ReactionsTableTable, List<ReactionsTableData>>
      _reactionsTableRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.reactionsTable,
              aliasName: $_aliasNameGenerator(
                  db.messagesTable.messageId, db.reactionsTable.messageId));

  $$ReactionsTableTableProcessedTableManager get reactionsTableRefs {
    final manager = $$ReactionsTableTableTableManager($_db, $_db.reactionsTable)
        .filter((f) => f.messageId.messageId($_item.messageId));

    final cache = $_typedResult.readTableOrNull(_reactionsTableRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$MessagesTableTableFilterComposer
    extends Composer<_$AppDatabase, $MessagesTableTable> {
  $$MessagesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get messageId => $composableBuilder(
      column: $table.messageId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get senderId => $composableBuilder(
      column: $table.senderId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get senderName => $composableBuilder(
      column: $table.senderName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get body => $composableBuilder(
      column: $table.body, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get messageType => $composableBuilder(
      column: $table.messageType, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lamportTs => $composableBuilder(
      column: $table.lamportTs, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get sentAt => $composableBuilder(
      column: $table.sentAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get deliveryState => $composableBuilder(
      column: $table.deliveryState, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get replyToMessageId => $composableBuilder(
      column: $table.replyToMessageId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get editedAt => $composableBuilder(
      column: $table.editedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isDeleted => $composableBuilder(
      column: $table.isDeleted, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isPinned => $composableBuilder(
      column: $table.isPinned, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get ttlSeconds => $composableBuilder(
      column: $table.ttlSeconds, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get expiresAt => $composableBuilder(
      column: $table.expiresAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fileId => $composableBuilder(
      column: $table.fileId, builder: (column) => ColumnFilters(column));

  $$RoomsTableTableFilterComposer get roomId {
    final $$RoomsTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.roomId,
        referencedTable: $db.roomsTable,
        getReferencedColumn: (t) => t.roomId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RoomsTableTableFilterComposer(
              $db: $db,
              $table: $db.roomsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> reactionsTableRefs(
      Expression<bool> Function($$ReactionsTableTableFilterComposer f) f) {
    final $$ReactionsTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.messageId,
        referencedTable: $db.reactionsTable,
        getReferencedColumn: (t) => t.messageId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ReactionsTableTableFilterComposer(
              $db: $db,
              $table: $db.reactionsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$MessagesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $MessagesTableTable> {
  $$MessagesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get messageId => $composableBuilder(
      column: $table.messageId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get senderId => $composableBuilder(
      column: $table.senderId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get senderName => $composableBuilder(
      column: $table.senderName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get body => $composableBuilder(
      column: $table.body, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get messageType => $composableBuilder(
      column: $table.messageType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lamportTs => $composableBuilder(
      column: $table.lamportTs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get sentAt => $composableBuilder(
      column: $table.sentAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get deliveryState => $composableBuilder(
      column: $table.deliveryState,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get replyToMessageId => $composableBuilder(
      column: $table.replyToMessageId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get editedAt => $composableBuilder(
      column: $table.editedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
      column: $table.isDeleted, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isPinned => $composableBuilder(
      column: $table.isPinned, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get ttlSeconds => $composableBuilder(
      column: $table.ttlSeconds, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get expiresAt => $composableBuilder(
      column: $table.expiresAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fileId => $composableBuilder(
      column: $table.fileId, builder: (column) => ColumnOrderings(column));

  $$RoomsTableTableOrderingComposer get roomId {
    final $$RoomsTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.roomId,
        referencedTable: $db.roomsTable,
        getReferencedColumn: (t) => t.roomId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RoomsTableTableOrderingComposer(
              $db: $db,
              $table: $db.roomsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$MessagesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $MessagesTableTable> {
  $$MessagesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get messageId =>
      $composableBuilder(column: $table.messageId, builder: (column) => column);

  GeneratedColumn<String> get senderId =>
      $composableBuilder(column: $table.senderId, builder: (column) => column);

  GeneratedColumn<String> get senderName => $composableBuilder(
      column: $table.senderName, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<int> get messageType => $composableBuilder(
      column: $table.messageType, builder: (column) => column);

  GeneratedColumn<int> get lamportTs =>
      $composableBuilder(column: $table.lamportTs, builder: (column) => column);

  GeneratedColumn<DateTime> get sentAt =>
      $composableBuilder(column: $table.sentAt, builder: (column) => column);

  GeneratedColumn<int> get deliveryState => $composableBuilder(
      column: $table.deliveryState, builder: (column) => column);

  GeneratedColumn<String> get replyToMessageId => $composableBuilder(
      column: $table.replyToMessageId, builder: (column) => column);

  GeneratedColumn<DateTime> get editedAt =>
      $composableBuilder(column: $table.editedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<bool> get isPinned =>
      $composableBuilder(column: $table.isPinned, builder: (column) => column);

  GeneratedColumn<int> get ttlSeconds => $composableBuilder(
      column: $table.ttlSeconds, builder: (column) => column);

  GeneratedColumn<DateTime> get expiresAt =>
      $composableBuilder(column: $table.expiresAt, builder: (column) => column);

  GeneratedColumn<String> get fileId =>
      $composableBuilder(column: $table.fileId, builder: (column) => column);

  $$RoomsTableTableAnnotationComposer get roomId {
    final $$RoomsTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.roomId,
        referencedTable: $db.roomsTable,
        getReferencedColumn: (t) => t.roomId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RoomsTableTableAnnotationComposer(
              $db: $db,
              $table: $db.roomsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> reactionsTableRefs<T extends Object>(
      Expression<T> Function($$ReactionsTableTableAnnotationComposer a) f) {
    final $$ReactionsTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.messageId,
        referencedTable: $db.reactionsTable,
        getReferencedColumn: (t) => t.messageId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ReactionsTableTableAnnotationComposer(
              $db: $db,
              $table: $db.reactionsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$MessagesTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $MessagesTableTable,
    MessagesTableData,
    $$MessagesTableTableFilterComposer,
    $$MessagesTableTableOrderingComposer,
    $$MessagesTableTableAnnotationComposer,
    $$MessagesTableTableCreateCompanionBuilder,
    $$MessagesTableTableUpdateCompanionBuilder,
    (MessagesTableData, $$MessagesTableTableReferences),
    MessagesTableData,
    PrefetchHooks Function({bool roomId, bool reactionsTableRefs})> {
  $$MessagesTableTableTableManager(_$AppDatabase db, $MessagesTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MessagesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MessagesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MessagesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> messageId = const Value.absent(),
            Value<String> roomId = const Value.absent(),
            Value<String> senderId = const Value.absent(),
            Value<String> senderName = const Value.absent(),
            Value<String> body = const Value.absent(),
            Value<int> messageType = const Value.absent(),
            Value<int> lamportTs = const Value.absent(),
            Value<DateTime> sentAt = const Value.absent(),
            Value<int> deliveryState = const Value.absent(),
            Value<String?> replyToMessageId = const Value.absent(),
            Value<DateTime?> editedAt = const Value.absent(),
            Value<bool> isDeleted = const Value.absent(),
            Value<bool> isPinned = const Value.absent(),
            Value<int> ttlSeconds = const Value.absent(),
            Value<DateTime?> expiresAt = const Value.absent(),
            Value<String?> fileId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MessagesTableCompanion(
            messageId: messageId,
            roomId: roomId,
            senderId: senderId,
            senderName: senderName,
            body: body,
            messageType: messageType,
            lamportTs: lamportTs,
            sentAt: sentAt,
            deliveryState: deliveryState,
            replyToMessageId: replyToMessageId,
            editedAt: editedAt,
            isDeleted: isDeleted,
            isPinned: isPinned,
            ttlSeconds: ttlSeconds,
            expiresAt: expiresAt,
            fileId: fileId,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String messageId,
            required String roomId,
            required String senderId,
            required String senderName,
            required String body,
            Value<int> messageType = const Value.absent(),
            required int lamportTs,
            required DateTime sentAt,
            Value<int> deliveryState = const Value.absent(),
            Value<String?> replyToMessageId = const Value.absent(),
            Value<DateTime?> editedAt = const Value.absent(),
            Value<bool> isDeleted = const Value.absent(),
            Value<bool> isPinned = const Value.absent(),
            Value<int> ttlSeconds = const Value.absent(),
            Value<DateTime?> expiresAt = const Value.absent(),
            Value<String?> fileId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MessagesTableCompanion.insert(
            messageId: messageId,
            roomId: roomId,
            senderId: senderId,
            senderName: senderName,
            body: body,
            messageType: messageType,
            lamportTs: lamportTs,
            sentAt: sentAt,
            deliveryState: deliveryState,
            replyToMessageId: replyToMessageId,
            editedAt: editedAt,
            isDeleted: isDeleted,
            isPinned: isPinned,
            ttlSeconds: ttlSeconds,
            expiresAt: expiresAt,
            fileId: fileId,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$MessagesTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {roomId = false, reactionsTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (reactionsTableRefs) db.reactionsTable
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (roomId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.roomId,
                    referencedTable:
                        $$MessagesTableTableReferences._roomIdTable(db),
                    referencedColumn:
                        $$MessagesTableTableReferences._roomIdTable(db).roomId,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (reactionsTableRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$MessagesTableTableReferences
                            ._reactionsTableRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$MessagesTableTableReferences(db, table, p0)
                                .reactionsTableRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.messageId == item.messageId),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$MessagesTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $MessagesTableTable,
    MessagesTableData,
    $$MessagesTableTableFilterComposer,
    $$MessagesTableTableOrderingComposer,
    $$MessagesTableTableAnnotationComposer,
    $$MessagesTableTableCreateCompanionBuilder,
    $$MessagesTableTableUpdateCompanionBuilder,
    (MessagesTableData, $$MessagesTableTableReferences),
    MessagesTableData,
    PrefetchHooks Function({bool roomId, bool reactionsTableRefs})>;
typedef $$ReactionsTableTableCreateCompanionBuilder = ReactionsTableCompanion
    Function({
  required String messageId,
  required String senderId,
  required String emoji,
  Value<int> rowid,
});
typedef $$ReactionsTableTableUpdateCompanionBuilder = ReactionsTableCompanion
    Function({
  Value<String> messageId,
  Value<String> senderId,
  Value<String> emoji,
  Value<int> rowid,
});

final class $$ReactionsTableTableReferences extends BaseReferences<
    _$AppDatabase, $ReactionsTableTable, ReactionsTableData> {
  $$ReactionsTableTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $MessagesTableTable _messageIdTable(_$AppDatabase db) =>
      db.messagesTable.createAlias($_aliasNameGenerator(
          db.reactionsTable.messageId, db.messagesTable.messageId));

  $$MessagesTableTableProcessedTableManager get messageId {
    final manager = $$MessagesTableTableTableManager($_db, $_db.messagesTable)
        .filter((f) => f.messageId($_item.messageId));
    final item = $_typedResult.readTableOrNull(_messageIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$ReactionsTableTableFilterComposer
    extends Composer<_$AppDatabase, $ReactionsTableTable> {
  $$ReactionsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get senderId => $composableBuilder(
      column: $table.senderId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get emoji => $composableBuilder(
      column: $table.emoji, builder: (column) => ColumnFilters(column));

  $$MessagesTableTableFilterComposer get messageId {
    final $$MessagesTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.messageId,
        referencedTable: $db.messagesTable,
        getReferencedColumn: (t) => t.messageId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MessagesTableTableFilterComposer(
              $db: $db,
              $table: $db.messagesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ReactionsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ReactionsTableTable> {
  $$ReactionsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get senderId => $composableBuilder(
      column: $table.senderId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get emoji => $composableBuilder(
      column: $table.emoji, builder: (column) => ColumnOrderings(column));

  $$MessagesTableTableOrderingComposer get messageId {
    final $$MessagesTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.messageId,
        referencedTable: $db.messagesTable,
        getReferencedColumn: (t) => t.messageId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MessagesTableTableOrderingComposer(
              $db: $db,
              $table: $db.messagesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ReactionsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReactionsTableTable> {
  $$ReactionsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get senderId =>
      $composableBuilder(column: $table.senderId, builder: (column) => column);

  GeneratedColumn<String> get emoji =>
      $composableBuilder(column: $table.emoji, builder: (column) => column);

  $$MessagesTableTableAnnotationComposer get messageId {
    final $$MessagesTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.messageId,
        referencedTable: $db.messagesTable,
        getReferencedColumn: (t) => t.messageId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MessagesTableTableAnnotationComposer(
              $db: $db,
              $table: $db.messagesTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ReactionsTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ReactionsTableTable,
    ReactionsTableData,
    $$ReactionsTableTableFilterComposer,
    $$ReactionsTableTableOrderingComposer,
    $$ReactionsTableTableAnnotationComposer,
    $$ReactionsTableTableCreateCompanionBuilder,
    $$ReactionsTableTableUpdateCompanionBuilder,
    (ReactionsTableData, $$ReactionsTableTableReferences),
    ReactionsTableData,
    PrefetchHooks Function({bool messageId})> {
  $$ReactionsTableTableTableManager(
      _$AppDatabase db, $ReactionsTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReactionsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReactionsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReactionsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> messageId = const Value.absent(),
            Value<String> senderId = const Value.absent(),
            Value<String> emoji = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ReactionsTableCompanion(
            messageId: messageId,
            senderId: senderId,
            emoji: emoji,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String messageId,
            required String senderId,
            required String emoji,
            Value<int> rowid = const Value.absent(),
          }) =>
              ReactionsTableCompanion.insert(
            messageId: messageId,
            senderId: senderId,
            emoji: emoji,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ReactionsTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({messageId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (messageId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.messageId,
                    referencedTable:
                        $$ReactionsTableTableReferences._messageIdTable(db),
                    referencedColumn: $$ReactionsTableTableReferences
                        ._messageIdTable(db)
                        .messageId,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$ReactionsTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ReactionsTableTable,
    ReactionsTableData,
    $$ReactionsTableTableFilterComposer,
    $$ReactionsTableTableOrderingComposer,
    $$ReactionsTableTableAnnotationComposer,
    $$ReactionsTableTableCreateCompanionBuilder,
    $$ReactionsTableTableUpdateCompanionBuilder,
    (ReactionsTableData, $$ReactionsTableTableReferences),
    ReactionsTableData,
    PrefetchHooks Function({bool messageId})>;
typedef $$FileTransfersTableTableCreateCompanionBuilder
    = FileTransfersTableCompanion Function({
  required String fileId,
  required String roomId,
  required String senderId,
  required String fileName,
  required String mimeType,
  required int totalBytes,
  required int chunkSize,
  required int totalChunks,
  Value<int> completedChunks,
  required Uint8List sha256Digest,
  Value<String?> localPath,
  Value<int> status,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$FileTransfersTableTableUpdateCompanionBuilder
    = FileTransfersTableCompanion Function({
  Value<String> fileId,
  Value<String> roomId,
  Value<String> senderId,
  Value<String> fileName,
  Value<String> mimeType,
  Value<int> totalBytes,
  Value<int> chunkSize,
  Value<int> totalChunks,
  Value<int> completedChunks,
  Value<Uint8List> sha256Digest,
  Value<String?> localPath,
  Value<int> status,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

final class $$FileTransfersTableTableReferences extends BaseReferences<
    _$AppDatabase, $FileTransfersTableTable, FileTransfersTableData> {
  $$FileTransfersTableTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $RoomsTableTable _roomIdTable(_$AppDatabase db) =>
      db.roomsTable.createAlias($_aliasNameGenerator(
          db.fileTransfersTable.roomId, db.roomsTable.roomId));

  $$RoomsTableTableProcessedTableManager get roomId {
    final manager = $$RoomsTableTableTableManager($_db, $_db.roomsTable)
        .filter((f) => f.roomId($_item.roomId));
    final item = $_typedResult.readTableOrNull(_roomIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$FileTransfersTableTableFilterComposer
    extends Composer<_$AppDatabase, $FileTransfersTableTable> {
  $$FileTransfersTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get fileId => $composableBuilder(
      column: $table.fileId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get senderId => $composableBuilder(
      column: $table.senderId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fileName => $composableBuilder(
      column: $table.fileName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get mimeType => $composableBuilder(
      column: $table.mimeType, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get totalBytes => $composableBuilder(
      column: $table.totalBytes, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get chunkSize => $composableBuilder(
      column: $table.chunkSize, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get totalChunks => $composableBuilder(
      column: $table.totalChunks, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get completedChunks => $composableBuilder(
      column: $table.completedChunks,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<Uint8List> get sha256Digest => $composableBuilder(
      column: $table.sha256Digest, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get localPath => $composableBuilder(
      column: $table.localPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$RoomsTableTableFilterComposer get roomId {
    final $$RoomsTableTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.roomId,
        referencedTable: $db.roomsTable,
        getReferencedColumn: (t) => t.roomId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RoomsTableTableFilterComposer(
              $db: $db,
              $table: $db.roomsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FileTransfersTableTableOrderingComposer
    extends Composer<_$AppDatabase, $FileTransfersTableTable> {
  $$FileTransfersTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get fileId => $composableBuilder(
      column: $table.fileId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get senderId => $composableBuilder(
      column: $table.senderId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fileName => $composableBuilder(
      column: $table.fileName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get mimeType => $composableBuilder(
      column: $table.mimeType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get totalBytes => $composableBuilder(
      column: $table.totalBytes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get chunkSize => $composableBuilder(
      column: $table.chunkSize, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get totalChunks => $composableBuilder(
      column: $table.totalChunks, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get completedChunks => $composableBuilder(
      column: $table.completedChunks,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<Uint8List> get sha256Digest => $composableBuilder(
      column: $table.sha256Digest,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get localPath => $composableBuilder(
      column: $table.localPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$RoomsTableTableOrderingComposer get roomId {
    final $$RoomsTableTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.roomId,
        referencedTable: $db.roomsTable,
        getReferencedColumn: (t) => t.roomId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RoomsTableTableOrderingComposer(
              $db: $db,
              $table: $db.roomsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FileTransfersTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $FileTransfersTableTable> {
  $$FileTransfersTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get fileId =>
      $composableBuilder(column: $table.fileId, builder: (column) => column);

  GeneratedColumn<String> get senderId =>
      $composableBuilder(column: $table.senderId, builder: (column) => column);

  GeneratedColumn<String> get fileName =>
      $composableBuilder(column: $table.fileName, builder: (column) => column);

  GeneratedColumn<String> get mimeType =>
      $composableBuilder(column: $table.mimeType, builder: (column) => column);

  GeneratedColumn<int> get totalBytes => $composableBuilder(
      column: $table.totalBytes, builder: (column) => column);

  GeneratedColumn<int> get chunkSize =>
      $composableBuilder(column: $table.chunkSize, builder: (column) => column);

  GeneratedColumn<int> get totalChunks => $composableBuilder(
      column: $table.totalChunks, builder: (column) => column);

  GeneratedColumn<int> get completedChunks => $composableBuilder(
      column: $table.completedChunks, builder: (column) => column);

  GeneratedColumn<Uint8List> get sha256Digest => $composableBuilder(
      column: $table.sha256Digest, builder: (column) => column);

  GeneratedColumn<String> get localPath =>
      $composableBuilder(column: $table.localPath, builder: (column) => column);

  GeneratedColumn<int> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$RoomsTableTableAnnotationComposer get roomId {
    final $$RoomsTableTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.roomId,
        referencedTable: $db.roomsTable,
        getReferencedColumn: (t) => t.roomId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RoomsTableTableAnnotationComposer(
              $db: $db,
              $table: $db.roomsTable,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FileTransfersTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FileTransfersTableTable,
    FileTransfersTableData,
    $$FileTransfersTableTableFilterComposer,
    $$FileTransfersTableTableOrderingComposer,
    $$FileTransfersTableTableAnnotationComposer,
    $$FileTransfersTableTableCreateCompanionBuilder,
    $$FileTransfersTableTableUpdateCompanionBuilder,
    (FileTransfersTableData, $$FileTransfersTableTableReferences),
    FileTransfersTableData,
    PrefetchHooks Function({bool roomId})> {
  $$FileTransfersTableTableTableManager(
      _$AppDatabase db, $FileTransfersTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FileTransfersTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FileTransfersTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FileTransfersTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> fileId = const Value.absent(),
            Value<String> roomId = const Value.absent(),
            Value<String> senderId = const Value.absent(),
            Value<String> fileName = const Value.absent(),
            Value<String> mimeType = const Value.absent(),
            Value<int> totalBytes = const Value.absent(),
            Value<int> chunkSize = const Value.absent(),
            Value<int> totalChunks = const Value.absent(),
            Value<int> completedChunks = const Value.absent(),
            Value<Uint8List> sha256Digest = const Value.absent(),
            Value<String?> localPath = const Value.absent(),
            Value<int> status = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              FileTransfersTableCompanion(
            fileId: fileId,
            roomId: roomId,
            senderId: senderId,
            fileName: fileName,
            mimeType: mimeType,
            totalBytes: totalBytes,
            chunkSize: chunkSize,
            totalChunks: totalChunks,
            completedChunks: completedChunks,
            sha256Digest: sha256Digest,
            localPath: localPath,
            status: status,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String fileId,
            required String roomId,
            required String senderId,
            required String fileName,
            required String mimeType,
            required int totalBytes,
            required int chunkSize,
            required int totalChunks,
            Value<int> completedChunks = const Value.absent(),
            required Uint8List sha256Digest,
            Value<String?> localPath = const Value.absent(),
            Value<int> status = const Value.absent(),
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              FileTransfersTableCompanion.insert(
            fileId: fileId,
            roomId: roomId,
            senderId: senderId,
            fileName: fileName,
            mimeType: mimeType,
            totalBytes: totalBytes,
            chunkSize: chunkSize,
            totalChunks: totalChunks,
            completedChunks: completedChunks,
            sha256Digest: sha256Digest,
            localPath: localPath,
            status: status,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$FileTransfersTableTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({roomId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (roomId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.roomId,
                    referencedTable:
                        $$FileTransfersTableTableReferences._roomIdTable(db),
                    referencedColumn: $$FileTransfersTableTableReferences
                        ._roomIdTable(db)
                        .roomId,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$FileTransfersTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $FileTransfersTableTable,
    FileTransfersTableData,
    $$FileTransfersTableTableFilterComposer,
    $$FileTransfersTableTableOrderingComposer,
    $$FileTransfersTableTableAnnotationComposer,
    $$FileTransfersTableTableCreateCompanionBuilder,
    $$FileTransfersTableTableUpdateCompanionBuilder,
    (FileTransfersTableData, $$FileTransfersTableTableReferences),
    FileTransfersTableData,
    PrefetchHooks Function({bool roomId})>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$PeersTableTableTableManager get peersTable =>
      $$PeersTableTableTableManager(_db, _db.peersTable);
  $$RoomsTableTableTableManager get roomsTable =>
      $$RoomsTableTableTableManager(_db, _db.roomsTable);
  $$MessagesTableTableTableManager get messagesTable =>
      $$MessagesTableTableTableManager(_db, _db.messagesTable);
  $$ReactionsTableTableTableManager get reactionsTable =>
      $$ReactionsTableTableTableManager(_db, _db.reactionsTable);
  $$FileTransfersTableTableTableManager get fileTransfersTable =>
      $$FileTransfersTableTableTableManager(_db, _db.fileTransfersTable);
}
