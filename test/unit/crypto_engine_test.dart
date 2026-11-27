import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter_test/flutter_test.dart';
import 'package:lanchat/core/errors/failures.dart';
import 'package:lanchat/data/crypto/crypto_engine.dart';

void main() {
  final crypto = CryptoEngine();

  group('CryptoEngine', () {
    test('Ed25519 sign and verify succeeds and rejects tampering', () async {
      final seed = crypto.generateRandomBytes(32);
      final kp = await crypto.generateEd25519FromSeed(seed);
      final pub = await kp.extractPublicKey();
      final msg = utf8.encode('lanchat-frame-digest');

      final sig = await crypto.sign(msg, kp);
      expect(
        await crypto.verifySignature(
          message: msg,
          signature: sig,
          ed25519PublicKey: pub.bytes,
        ),
        isTrue,
      );

      final tampered = Uint8List.fromList(msg)..[0] ^= 0xFF;
      expect(
        await crypto.verifySignature(
          message: tampered,
          signature: sig,
          ed25519PublicKey: pub.bytes,
        ),
        isFalse,
      );
    });

    test('Noise XX X25519 + ChaCha20-Poly1305 encrypts and authenticates AAD', () async {
      final alice = await crypto.generateEphemeralX25519();
      final bob = await crypto.generateEphemeralX25519();
      final alicePub = await alice.extractPublicKey();
      final bobPub = await bob.extractPublicKey();

      final aliceKey = await crypto.deriveNoiseSessionKey(
        localEphemeral: alice,
        remoteEphemeralPublicKey: bobPub.bytes,
        transcriptContext: 'session-1',
      );
      final bobKey = await crypto.deriveNoiseSessionKey(
        localEphemeral: bob,
        remoteEphemeralPublicKey: alicePub.bytes,
        transcriptContext: 'session-1',
      );

      final enc = await crypto.encryptAead(
        key: aliceKey,
        plaintext: Uint8List.fromList(utf8.encode('hello mesh')),
        roomId: 'room1',
        senderId: 'alice',
        messageId: '01JTEST',
      );

      final dec = await crypto.decryptAead(
        key: bobKey,
        nonce: enc.nonce,
        ciphertextWithMac: enc.ciphertext,
        roomId: 'room1',
        senderId: 'alice',
        messageId: '01JTEST',
      );
      expect(utf8.decode(dec), 'hello mesh');

      // Mismatched AAD must fail AEAD authentication
      expect(
        () => crypto.decryptAead(
          key: bobKey,
          nonce: enc.nonce,
          ciphertextWithMac: enc.ciphertext,
          roomId: 'wrong-room',
          senderId: 'alice',
          messageId: '01JTEST',
        ),
        throwsA(isA<CryptoFailure>()),
      );
    });
  });
}
