import 'package:flutter/foundation.dart';

/// Simple application logger.
class AppLogger {
  AppLogger._();

  static void d(String message, {String? tag}) {
    if (kDebugMode) {
      debugPrint('[${tag ?? 'RhythmQuest'}] $message');
    }
  }

  static void e(String message, {Object? error, StackTrace? stackTrace}) {
    if (kDebugMode) {
      debugPrint('[ERROR] $message');
      if (error != null) debugPrint('Error: $error');
      if (stackTrace != null) debugPrint('Stack: $stackTrace');
    }
  }
}
