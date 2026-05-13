import 'package:flutter/foundation.dart';
import 'package:doctor_appointment_app/core/services/logging/error_console.dart';

/// Console-only error reporting (no third-party crash SDK).
class CrashReporting {
  CrashReporting._();

  /// Always `true`; kept for callers that gated on remote reporting readiness.
  static bool get isReady => true;

  static Future<void> initialize() async {}

  static Future<void> setCollectionEnabled(bool enabled) async {}

  static void recordFlutterFatalError(FlutterErrorDetails details) {
    logFlutterFrameworkErrorToConsole(details);
  }

  static void recordError(
    Object error,
    StackTrace? stackTrace, {
    bool fatal = false,
    String? reason,
  }) {
    logErrorToConsole(
      error,
      stackTrace,
      context: reason ?? (fatal ? 'Fatal error' : 'Error'),
    );
  }
}
