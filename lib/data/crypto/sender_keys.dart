import 'dart:convert';
import 'dart:typed_data';
import 'package:cryptography/cryptography.dart';
import 'package:lanchat/core/constants/app_constants.dart';
import 'package:lanchat/data/crypto/crypto_engine.dart';

/// Manages per-room Sender Keys for E2EE group rooms, with forward-secure
/// rotation whenever a member leaves or is removed.
final class SenderKeyStore {
  SenderKeyStore(this._crypto);

  final CryptoEngine _crypto;

  // (roomId, senderId) -> SecretKey
  final Map<String, Map<String, SecretKey>> _keys = {};
  final Map<String, int> _epochs = {};

  /// Returns the local device's current SenderKey for [roomId], creating one
  /// deterministically for the public lobby or randomly for private rooms.
  Future<SecretKey> getOrCreateLocalKey({
    required String roomId,
    required String localPeerId,
  }) async {
    final roomKeys = _keys.putIfAbsent(roomId, () => {});
    final existing = roomKeys[localPeerId];
    if (existing != null) return existing;

    final Uint8List raw;
    if (roomId == AppConstants.publicLobbyRoomId) {
      // Public LAN Lobby uses a well-known domain-separated key so any
      // discovering LAN peer can participate immediately.
      raw = await _crypto.sha256Bytes(utf8.encode('lanchat-public-lobby-v1'));
    } else {
      raw = _crypto.generateRandomBytes(32);
    }
    final key = SecretKey(raw);
    roomKeys[localPeerId] = key;
    _epochs.putIfAbsent(roomId, () => 1);
    return key;
  }

  /// Stores a remote peer's SenderKey received over a Noise XX 1:1 channel.
  void setPeerSenderKey({
    required String roomId,
    required String senderId,
    required Uint8List rawKey32,
  }) {
    _keys.putIfAbsent(roomId, () => {})[senderId] = SecretKey(rawKey32);
  }

  /// Retrieves a peer's SenderKey (falls back to lobby key for public lobby).
  Future<SecretKey?> getPeerSenderKey({
    required String roomId,
    required String senderId,
  }) async {
    final existing = _keys[roomId]?[senderId];
    if (existing != null) return existing;
    if (roomId == AppConstants.publicLobbyRoomId) {
      final raw = await _crypto.sha256Bytes(utf8.encode('lanchat-public-lobby-v1'));
      final key = SecretKey(raw);
      _keys.putIfAbsent(roomId, () => {})[senderId] = key;
      return key;
    }
    return null;
  }

  /// Rotates the local SenderKey for [roomId] (e.g. on member leave).
  Future<Uint8List> rotateLocalKey({
    required String roomId,
    required String localPeerId,
  }) async {
    final raw = _crypto.generateRandomBytes(32);
    _keys.putIfAbsent(roomId, () => {})[localPeerId] = SecretKey(raw);
    _epochs[roomId] = (_epochs[roomId] ?? 1) + 1;
    return raw;
  }

  int currentEpoch(String roomId) => _epochs[roomId] ?? 1;
}
