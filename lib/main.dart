import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lanchat/app.dart';
import 'package:lanchat/core/utils/logger.dart';

void main() {
  runZonedGuarded(
    () {
      WidgetsFlutterBinding.ensureInitialized();
      FlutterError.onError = (details) {
        AppLogger.error(
          'FlutterError',
          details.exceptionAsString(),
          details.exception,
          details.stack,
        );
      };
      runApp(const ProviderScope(child: LanChatApp()));
    },
    (error, stack) {
      AppLogger.error('Zone', 'Uncaught async error', error, stack);
    },
  );
}
