import 'dart:typed_data';
import 'package:lanchat/domain/entities/peer.dart';

/// Public identity summary of the local device.
final class LocalIdentity {
  const LocalIdentity({
    required this.peerId,
    required this.ed25519PublicKey,
    required this.fingerprint,
  });

  final String peerId;
  final Uint8List ed25519PublicKey;
  final String fingerprint;
}

/// Abstract contract for identity, key exchange, TOFU verification, and room keys.
abstract interface class SecurityRepository {
  Future<LocalIdentity> getOrCreateIdentity();
  Future<String> getOrCreateDatabaseKeyHex();

  /// Verifies a peer's Ed25519 key against TOFU storage.
  /// Throws [PeerKeyChangedFailure] if the key differs from the pinned key.
  Future<TrustStatus> checkOrPinPeerKey({
    required String peerId,
    required String displayName,
    required int avatarColor,
    required Uint8List ed25519PublicKey,
  });

  /// Marks a peer as QR-verified when scanned fingerprint matches.
  Future<bool> verifyPeerFingerprint({
    required String peerId,
    required String scannedFingerprint,
  });

  Future<void> rotateRoomSenderKey(String roomId);
  Future<Uint8List> derivePassphraseRoomKey({
    required String roomId,
    required String passphrase,
  });
}
