import 'dart:math';
import 'dart:typed_data';

/// Spec-compliant 128-bit monotonic ULID generator (Crockford Base32, 26 chars).
///
/// Guarantees lexicographical sortability and strict monotonicity within the
/// same millisecond on a given device.
final class UlidGenerator {
  UlidGenerator._();

  static const String _alphabet = '0123456789ABCDEFGHJKMNPQRSTVWXYZ';
  static final Random _rng = Random.secure();

  static int _lastMs = 0;
  static final Uint8List _lastRandom = Uint8List(10);

  /// Generates a new 26-character uppercase ULID string.
  static String next() {
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final bytes = Uint8List(16);

    // 48-bit big-endian timestamp
    bytes[0] = (nowMs >> 40) & 0xFF;
    bytes[1] = (nowMs >> 32) & 0xFF;
    bytes[2] = (nowMs >> 24) & 0xFF;
    bytes[3] = (nowMs >> 16) & 0xFF;
    bytes[4] = (nowMs >> 8) & 0xFF;
    bytes[5] = nowMs & 0xFF;

    if (nowMs == _lastMs) {
      // Increment 80-bit random component monotonically
      var carry = 1;
      for (var i = 9; i >= 0 && carry > 0; i--) {
        final sum = _lastRandom[i] + carry;
        _lastRandom[i] = sum & 0xFF;
        carry = sum >> 8;
      }
      if (carry > 0) {
        // Extremely unlikely 80-bit overflow within 1ms: reseed
        _fillRandom(_lastRandom);
      }
    } else {
      _lastMs = nowMs;
      _fillRandom(_lastRandom);
    }

    bytes.setRange(6, 16, _lastRandom);
    return _encodeBase32(bytes);
  }

  /// Validates that [value] is a well-formed 26-char Crockford Base32 ULID.
  static bool isValid(String value) {
    if (value.length != 26) return false;
    for (var i = 0; i < 26; i++) {
      if (!_alphabet.contains(value[i])) return false;
    }
    return true;
  }

  static void _fillRandom(Uint8List target) {
    for (var i = 0; i < target.length; i++) {
      target[i] = _rng.nextInt(256);
    }
  }

  static String _encodeBase32(Uint8List b) {
    final out = StringBuffer();
    // 128 bits -> 26 Base32 chars (first char uses 2 bits + 3 leading zero bits)
    out.write(_alphabet[(b[0] & 0xE0) >> 5]);
    out.write(_alphabet[b[0] & 0x1F]);
    out.write(_alphabet[(b[1] & 0xF8) >> 3]);
    out.write(_alphabet[((b[1] & 0x07) << 2) | ((b[2] & 0xC0) >> 6)]);
    out.write(_alphabet[(b[2] & 0x3E) >> 1]);
    out.write(_alphabet[((b[2] & 0x01) << 4) | ((b[3] & 0xF0) >> 4)]);
    out.write(_alphabet[((b[3] & 0x0F) << 1) | ((b[4] & 0x80) >> 7)]);
    out.write(_alphabet[(b[4] & 0x7C) >> 2]);
    out.write(_alphabet[((b[4] & 0x03) << 3) | ((b[5] & 0xE0) >> 5)]);
    out.write(_alphabet[b[5] & 0x1F]);

    out.write(_alphabet[(b[6] & 0xF8) >> 3]);
    out.write(_alphabet[((b[6] & 0x07) << 2) | ((b[7] & 0xC0) >> 6)]);
    out.write(_alphabet[(b[7] & 0x3E) >> 1]);
    out.write(_alphabet[((b[7] & 0x01) << 4) | ((b[8] & 0xF0) >> 4)]);
    out.write(_alphabet[((b[8] & 0x0F) << 1) | ((b[9] & 0x80) >> 7)]);
    out.write(_alphabet[(b[9] & 0x7C) >> 2]);
    out.write(_alphabet[((b[9] & 0x03) << 3) | ((b[10] & 0xE0) >> 5)]);
    out.write(_alphabet[b[10] & 0x1F]);

    out.write(_alphabet[(b[11] & 0xF8) >> 3]);
    out.write(_alphabet[((b[11] & 0x07) << 2) | ((b[12] & 0xC0) >> 6)]);
    out.write(_alphabet[(b[12] & 0x3E) >> 1]);
    out.write(_alphabet[((b[12] & 0x01) << 4) | ((b[13] & 0xF0) >> 4)]);
    out.write(_alphabet[((b[13] & 0x0F) << 1) | ((b[14] & 0x80) >> 7)]);
    out.write(_alphabet[(b[14] & 0x7C) >> 2]);
    out.write(_alphabet[((b[14] & 0x03) << 3) | ((b[15] & 0xE0) >> 5)]);
    out.write(_alphabet[b[15] & 0x1F]);

    return out.toString();
  }
}
