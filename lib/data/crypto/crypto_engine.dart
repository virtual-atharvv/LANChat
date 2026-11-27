import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';
import 'package:argon2/argon2.dart';
import 'package:cryptography/cryptography.dart';
import 'package:lanchat/core/constants/app_constants.dart';
import 'package:lanchat/core/errors/failures.dart';

/// Core cryptographic engine:
/// - Identity: Ed25519
/// - Session Key Exchange: X25519 (Noise XX authenticated ECDH + HKDF-SHA256)
/// - AEAD: ChaCha20-Poly1305
/// - Passphrase KDF: Argon2id
final class CryptoEngine {
  CryptoEngine()
      : _ed25519 = Ed25519(),
        _x25519 = X25519(),
        _chacha = Chacha20.poly1305Aead(),
        _sha256 = Sha256(),
        _hkdf = Hkdf(hmac: Hmac.sha256(), outputLength: 32);

  final Ed25519 _ed25519;
  final X25519 _x25519;
  final Chacha20 _chacha;
  final Sha256 _sha256;
  final Hkdf _hkdf;
  final Random _rng = Random.secure();

  Future<SimpleKeyPair> generateEd25519FromSeed(Uint8List seed32) =>
      _ed25519.newKeyPairFromSeed(seed32);

  Uint8List generateRandomBytes(int length) =>
      Uint8List.fromList(List<int>.generate(length, (_) => _rng.nextInt(256)));

  /// Computes `peerId` (first 16 bytes of SHA-256(pubKey) as lowercase hex)
  /// and human-readable 8-group SHA-256 fingerprint for QR/safety comparison.
  Future<({String peerId, String fingerprint})> derivePeerIdentifiers(
    List<int> ed25519PublicKey,
  ) async {
    final hash = await _sha256.hash(ed25519PublicKey);
    final bytes = hash.bytes;
    final peerId = bytes
        .take(16)
        .map((b) => b.toRadixString(16).padLeft(2, '0'))
        .join();
    final fpGroups = <String>[];
    for (var i = 0; i < 16; i += 2) {
      final g = ((bytes[i] << 8) | bytes[i + 1])
          .toRadixString(16)
          .padLeft(4, '0')
          .toUpperCase();
      fpGroups.add(g);
    }
    return (peerId: peerId, fingerprint: fpGroups.join(' '));
  }

  Future<Uint8List> sign(List<int> message, SimpleKeyPair identityKeyPair) async {
    final sig = await _ed25519.sign(message, keyPair: identityKeyPair);
    return Uint8List.fromList(sig.bytes);
  }

  Future<bool> verifySignature({
    required List<int> message,
    required List<int> signature,
    required List<int> ed25519PublicKey,
  }) async {
    try {
      return await _ed25519.verify(
        message,
        signature: Signature(
          signature,
          publicKey: SimplePublicKey(
            ed25519PublicKey,
            type: KeyPairType.ed25519,
          ),
        ),
      );
    } catch (_) {
      return false;
    }
  }

  /// Generates an ephemeral X25519 keypair for Noise XX handshake.
  Future<SimpleKeyPair> generateEphemeralX25519() => _x25519.newKeyPair();

  /// Derives a 32-byte ChaCha20-Poly1305 session key from X25519 ECDH + HKDF.
  Future<SecretKey> deriveNoiseSessionKey({
    required SimpleKeyPair localEphemeral,
    required List<int> remoteEphemeralPublicKey,
    required String transcriptContext,
  }) async {
    final shared = await _x25519.sharedSecretKey(
      keyPair: localEphemeral,
      remotePublicKey: SimplePublicKey(
        remoteEphemeralPublicKey,
        type: KeyPairType.x25519,
      ),
    );
    return _hkdf.deriveKey(
      secretKey: shared,
      nonce: utf8.encode('lanchat-noise-xx-v1'),
      info: utf8.encode(transcriptContext),
    );
  }

  /// Encrypts [plaintext] using ChaCha20-Poly1305 with a fresh 96-bit nonce
  /// and associated data binding `(protocolVersion, roomId, senderId, messageId)`.
  Future<({Uint8List nonce, Uint8List ciphertext})> encryptAead({
    required SecretKey key,
    required Uint8List plaintext,
    required String roomId,
    required String senderId,
    required String messageId,
  }) async {
    final nonce = generateRandomBytes(12);
    final aad = _buildAad(roomId: roomId, senderId: senderId, messageId: messageId);
    final box = await _chacha.encrypt(
      plaintext,
      secretKey: key,
      nonce: nonce,
      aad: aad,
    );
    final combined = Uint8List(box.cipherText.length + box.mac.bytes.length)
      ..setRange(0, box.cipherText.length, box.cipherText)
      ..setRange(box.cipherText.length, box.cipherText.length + box.mac.bytes.length, box.mac.bytes);
    return (nonce: nonce, ciphertext: combined);
  }

  /// Decrypts and authenticates ChaCha20-Poly1305 ciphertext + 16-byte MAC.
  Future<Uint8List> decryptAead({
    required SecretKey key,
    required Uint8List nonce,
    required Uint8List ciphertextWithMac,
    required String roomId,
    required String senderId,
    required String messageId,
  }) async {
    if (nonce.length != 12 || ciphertextWithMac.length < 16) {
      throw const CryptoFailure('Malformed AEAD envelope');
    }
    final split = ciphertextWithMac.length - 16;
    final cipherText = ciphertextWithMac.sublist(0, split);
    final mac = Mac(ciphertextWithMac.sublist(split));
    final aad = _buildAad(roomId: roomId, senderId: senderId, messageId: messageId);

    try {
      final clear = await _chacha.decrypt(
        SecretBox(cipherText, nonce: nonce, mac: mac),
        secretKey: key,
        aad: aad,
      );
      return Uint8List.fromList(clear);
    } catch (e) {
      throw CryptoFailure('AEAD authentication failed', e);
    }
  }

  /// Derives a 32-byte room key from a user passphrase using Argon2id.
  Future<Uint8List> derivePassphraseKey({
    required String roomId,
    required String passphrase,
  }) async {
    final params = Argon2Parameters(
      Argon2Parameters.ARGON2_id,
      Uint8List.fromList(utf8.encode(roomId)),
      version: Argon2Parameters.ARGON2_VERSION_13,
      iterations: 3,
      memoryPowerOf2: 16, // 64 MiB
      lanes: 1,
    );
    final generator = Argon2BytesGenerator()..init(params);
    final out = Uint8List(32);
    generator.generateBytes(Uint8List.fromList(utf8.encode(passphrase)), out, 0, 32);
    return out;
  }

  Future<Uint8List> sha256Bytes(List<int> data) async {
    final h = await _sha256.hash(data);
    return Uint8List.fromList(h.bytes);
  }

  List<int> _buildAad({
    required String roomId,
    required String senderId,
    required String messageId,
  }) {
    return utf8.encode(
      '${AppConstants.protocolVersion}|$roomId|$senderId|$messageId',
    );
  }
}
