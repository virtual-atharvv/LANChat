import 'dart:developer' as dev;
import 'package:flutter/foundation.dart';

/// Security-hardened structured logger.
///
/// Never logs plaintext message bodies, cryptographic keys, or passphrases.
abstract final class AppLogger {
  static void info(String tag, String message) {
    if (kDebugMode) {
      dev.log(message, name: 'LANChat.$tag', level: 800);
    }
  }

  static void warn(String tag, String message, [Object? error]) {
    if (kDebugMode) {
      dev.log(message, name: 'LANChat.$tag', level: 900, error: error);
    }
  }

  static void error(String tag, String message, [Object? error, StackTrace? st]) {
    dev.log(
      message,
      name: 'LANChat.$tag',
      level: 1000,
      error: error,
      stackTrace: st,
    );
  }

  /// Redacts sensitive identifiers or keys to a safe 8-char prefix.
  static String redact(String value) {
    if (value.length <= 8) return '***';
    return '${value.substring(0, 8)}...';
  }
}
