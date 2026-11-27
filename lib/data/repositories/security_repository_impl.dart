import 'package:cryptography/cryptography.dart';
import 'package:drift/drift.dart';
import 'package:lanchat/core/errors/failures.dart';
import 'package:lanchat/data/crypto/crypto_engine.dart';
import 'package:lanchat/data/crypto/key_store.dart';
import 'package:lanchat/data/crypto/sender_keys.dart';
import 'package:lanchat/data/db/app_database.dart';
import 'package:lanchat/data/protocol/frame_codec.dart';
import 'package:lanchat/data/protocol/lanchat_pb.dart';
import 'package:lanchat/data/repositories/chat_repository_impl.dart';
import 'package:lanchat/domain/entities/peer.dart';
import 'package:lanchat/domain/repositories/security_repository.dart';

/// Concrete security repository implementing Ed25519 identity, TOFU + QR
/// verification, Sender Keys, and [RoomPayloadCipher].
final class SecurityRepositoryImpl
    implements SecurityRepository, RoomPayloadCipher {
  SecurityRepositoryImpl({
    required AppDatabase db,
    required SecureKeyStore keyStore,
    required CryptoEngine crypto,
    SenderKeyStore? senderKeys,
    FrameCodec codec = const FrameCodec(),
  })  : _db = db,
        _keyStore = keyStore,
        _crypto = crypto,
        _senderKeys = senderKeys ?? SenderKeyStore(crypto),
        _codec = codec;

  final AppDatabase _db;
  final SecureKeyStore _keyStore;
  final CryptoEngine _crypto;
  final SenderKeyStore _senderKeys;
  final FrameCodec _codec;

  SimpleKeyPair? _identityKeyPair;
  LocalIdentity? _cachedIdentity;

  @override
  Future<LocalIdentity> getOrCreateIdentity() async {
    if (_cachedIdentity != null) return _cachedIdentity!;

    var seed = await _keyStore.readIdentitySeed();
    if (seed == null || seed.length != 32) {
      seed = _crypto.generateRandomBytes(32);
      await _keyStore.writeIdentitySeed(seed);
    }

    final kp = await _crypto.generateEd25519FromSeed(seed);
    _identityKeyPair = kp;
    final pub = await kp.extractPublicKey();
    final ids = await _crypto.derivePeerIdentifiers(pub.bytes);

    _cachedIdentity = LocalIdentity(
      peerId: ids.peerId,
      ed25519PublicKey: Uint8List.fromList(pub.bytes),
      fingerprint: ids.fingerprint,
    );
    return _cachedIdentity!;
  }

  @override
  Future<String> getOrCreateDatabaseKeyHex() =>
      _keyStore.getOrCreateDatabaseKeyHex();

  @override
  Future<TrustStatus> checkOrPinPeerKey({
    required String peerId,
    required String displayName,
    required int avatarColor,
    required Uint8List ed25519PublicKey,
  }) async {
    final ids = await _crypto.derivePeerIdentifiers(ed25519PublicKey);
    final existing = await _db.getPeer(peerId);

    if (existing != null && existing.ed25519PublicKey.isNotEmpty) {
      if (existing.fingerprint != ids.fingerprint) {
        await _db.upsertPeer(
          PeersTableCompanion(
            peerId: Value(peerId),
            displayName: Value(displayName),
            avatarColor: Value(avatarColor),
            ed25519PublicKey: Value(existing.ed25519PublicKey),
            fingerprint: Value(existing.fingerprint),
            trustStatus: Value(TrustStatus.keyChanged.index),
            lastSeenAt: Value(DateTime.now()),
          ),
        );
        throw PeerKeyChangedFailure(
          peerId: peerId,
          expectedFingerprint: existing.fingerprint,
          actualFingerprint: ids.fingerprint,
        );
      }
      return TrustStatus.values[existing.trustStatus];
    }

    await _db.upsertPeer(
      PeersTableCompanion.insert(
        peerId: peerId,
        displayName: displayName,
        avatarColor: avatarColor,
        ed25519PublicKey: ed25519PublicKey,
        fingerprint: ids.fingerprint,
        trustStatus: Value(TrustStatus.unverified.index),
        lastSeenAt: DateTime.now(),
      ),
    );
    return TrustStatus.unverified;
  }

  @override
  Future<bool> verifyPeerFingerprint({
    required String peerId,
    required String scannedFingerprint,
  }) async {
    final existing = await _db.getPeer(peerId);
    if (existing == null) return false;
    final matches =
        existing.fingerprint.trim().toUpperCase() ==
        scannedFingerprint.trim().toUpperCase();
    if (matches) {
      await _db.upsertPeer(
        PeersTableCompanion(
          peerId: Value(peerId),
          displayName: Value(existing.displayName),
          avatarColor: Value(existing.avatarColor),
          ed25519PublicKey: Value(existing.ed25519PublicKey),
          fingerprint: Value(existing.fingerprint),
          trustStatus: Value(TrustStatus.verified.index),
          lastSeenAt: Value(DateTime.now()),
        ),
      );
    }
    return matches;
  }

  @override
  Future<void> rotateRoomSenderKey(String roomId) async {
    final id = await getOrCreateIdentity();
    await _senderKeys.rotateLocalKey(roomId: roomId, localPeerId: id.peerId);
  }

  @override
  Future<Uint8List> derivePassphraseRoomKey({
    required String roomId,
    required String passphrase,
  }) =>
      _crypto.derivePassphraseKey(roomId: roomId, passphrase: passphrase);

  @override
  Future<({Uint8List nonce, Uint8List ciphertext})> encrypt({
    required String roomId,
    required String messageId,
    required Uint8List plaintext,
  }) async {
    final id = await getOrCreateIdentity();
    final key = await _senderKeys.getOrCreateLocalKey(
      roomId: roomId,
      localPeerId: id.peerId,
    );
    return _crypto.encryptAead(
      key: key,
      plaintext: plaintext,
      roomId: roomId,
      senderId: id.peerId,
      messageId: messageId,
    );
  }

  @override
  Future<Uint8List> decrypt({
    required String roomId,
    required String senderId,
    required String messageId,
    required Uint8List nonce,
    required Uint8List ciphertext,
  }) async {
    final key = await _senderKeys.getPeerSenderKey(
      roomId: roomId,
      senderId: senderId,
    );
    if (key == null) {
      throw CryptoFailure('No sender key for peer $senderId in room $roomId');
    }
    return _crypto.decryptAead(
      key: key,
      nonce: nonce,
      ciphertextWithMac: ciphertext,
      roomId: roomId,
      senderId: senderId,
      messageId: messageId,
    );
  }

  @override
  Future<Uint8List> signFrameDigest(LanFrame frame) async {
    await getOrCreateIdentity();
    final kp = _identityKeyPair!;
    final digest = _codec.signatureDigestInput(frame);
    return _crypto.sign(digest, kp);
  }
}
