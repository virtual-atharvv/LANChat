import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Hardware-backed key storage (Android Keystore / iOS Keychain) wrapper.
final class SecureKeyStore {
  SecureKeyStore({FlutterSecureStorage? storage})
      : _storage = storage ??
            const FlutterSecureStorage(
              aOptions: AndroidOptions(encryptedSharedPreferences: true),
              iOptions: IOSOptions(
                accessibility: KeychainAccessibility.first_unlock_this_device,
              ),
            );

  final FlutterSecureStorage _storage;

  static const String _identitySeedKey = 'lanchat_ed25519_seed_v1';
  static const String _dbHexKey = 'lanchat_sqlcipher_key_v1';
  static const String _displayNameKey = 'lanchat_display_name';
  static const String _avatarColorKey = 'lanchat_avatar_color';

  Future<Uint8List?> readIdentitySeed() async {
    final encoded = await _storage.read(key: _identitySeedKey);
    if (encoded == null) return null;
    return base64Decode(encoded);
  }

  Future<void> writeIdentitySeed(Uint8List seed32) async {
    await _storage.write(key: _identitySeedKey, value: base64Encode(seed32));
  }

  Future<String> getOrCreateDatabaseKeyHex() async {
    final existing = await _storage.read(key: _dbHexKey);
    if (existing != null && existing.length == 64) {
      return existing;
    }
    final rng = Random.secure();
    final bytes = Uint8List.fromList(
      List<int>.generate(32, (_) => rng.nextInt(256)),
    );
    final hex = bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
    await _storage.write(key: _dbHexKey, value: hex);
    return hex;
  }

  Future<({String name, int color})?> readProfile() async {
    final name = await _storage.read(key: _displayNameKey);
    final colorStr = await _storage.read(key: _avatarColorKey);
    if (name == null || name.isEmpty) return null;
    final color = int.tryParse(colorStr ?? '') ?? 0xFF00D2A0;
    return (name: name, color: color);
  }

  Future<void> writeProfile({required String name, required int color}) async {
    await _storage.write(key: _displayNameKey, value: name);
    await _storage.write(key: _avatarColorKey, value: color.toString());
  }
}
