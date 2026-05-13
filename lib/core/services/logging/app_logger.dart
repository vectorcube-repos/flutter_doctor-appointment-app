import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:logger/logger.dart';

/// App-wide logger that wraps the `logger` package.
///
/// Expected `.env` flags:
/// - `ENABLE_LOGGING=true|false`
///
/// Use the `forceLog` parameter on any log method to bypass `ENABLE_LOGGING`.
class AppLogger {
  AppLogger({
    Logger? logger,
    bool? enableLogging,
  }) : _logger = logger ?? Logger(),
       _enableLogging = enableLogging ?? _readBool('ENABLE_LOGGING');

  final Logger _logger;
  final bool _enableLogging;

  static bool _readBool(String key) {
    final value = dotenv.env[key];
    if (value == null) return false;
    return value.toLowerCase() == 'true';
  }

  bool _shouldLog(bool forceLog) => forceLog || _enableLogging;

  void log(String message, {bool forceLog = false}) {
    if (_shouldLog(forceLog)) {
      _logger.d(message);
    }
  }

  void logInfo(String message, {bool forceLog = false}) {
    if (_shouldLog(forceLog)) {
      _logger.i(message);
    }
  }

  void logAlert(String message, {bool forceLog = false}) {
    if (_shouldLog(forceLog)) {
      _logger.w(message);
    }
  }

  void logError(
    String message, {
    Object? error,
    StackTrace? stackTrace,
    bool forceLog = false,
  }) {
    if (_shouldLog(forceLog)) {
      _logger.e(message, error: error, stackTrace: stackTrace);
    }
  }
}
