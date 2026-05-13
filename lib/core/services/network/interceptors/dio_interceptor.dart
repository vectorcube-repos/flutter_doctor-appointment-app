import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:doctor_appointment_app/core/services/logging/crash_reporting.dart';
import 'package:doctor_appointment_app/core/services/storage/secure_storage_service.dart';

class DioInterceptor extends Interceptor {
  final SecureStorageService _secureStorage;

  DioInterceptor(this._secureStorage);

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (kDebugMode) {
      return handler.next(err);
    }

    final request = err.requestOptions;

    try {
      final errorCategory = _categorizeError(err);
      final statusCode = err.response?.statusCode ?? 0;
      final userId = await _secureStorage.getUserId();
      final userContext = userId != null ? ' (User: $userId)' : '';
      final reason = '[$errorCategory] ${request.method} ${request.path} - '
          'Status: $statusCode$userContext\n'
          'URL: ${request.uri}\n'
          'Type: ${err.type.name}\n'
          'Response: ${_sanitize(err.response?.data)}';

      CrashReporting.recordError(
        err,
        err.stackTrace,
        fatal: false,
        reason: reason,
      );
    } catch (_) {
      // NEVER allow interceptor to break calls
    }

    return handler.next(err);
  }

  /// Categorizes the error type for better debugging
  String _categorizeError(DioException err) {
    if (err.response != null) {
      final status = err.response!.statusCode ?? 0;
      if (status >= 400 && status < 500) {
        return 'Client Error';
      }
      if (status >= 500) {
        return 'Server Error';
      }
    }

    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return 'Timeout Error';
      case DioExceptionType.connectionError:
        return 'Network Error';
      case DioExceptionType.badCertificate:
        return 'Certificate Error';
      case DioExceptionType.cancel:
        return 'Request Cancelled';
      default:
        return 'Unknown Error';
    }
  }

  /// Recursively sanitizes sensitive data from maps
  String _sanitize(dynamic data) {
    if (data == null) return 'null';

    if (data is Map) {
      return _sanitizeMap(data).toString();
    }

    if (data is List) {
      return data.map((item) => _sanitize(item)).toList().toString();
    }

    if (data is String) {
      final lower = data.toLowerCase();
      if (lower.contains('password') ||
          lower.contains('token') ||
          lower.contains('authorization') ||
          lower.contains('secret')) {
        return '[REDACTED]';
      }
    }

    return data.toString();
  }

  /// Recursively sanitizes a map, handling nested structures
  Map<String, dynamic> _sanitizeMap(Map<dynamic, dynamic> data) {
    final sanitized = <String, dynamic>{};

    final sensitivePatterns = [
      'password',
      'token',
      'access_token',
      'refresh_token',
      'authorization',
      'secret',
      'api_key',
      'apikey',
      'private_key',
      'client_secret',
      'credit_card',
      'card_number',
      'cvv',
      'ssn',
      'pin',
    ];

    for (final entry in data.entries) {
      final key = entry.key.toString().toLowerCase();
      final value = entry.value;

      final isSensitive = sensitivePatterns.any((pattern) => key.contains(pattern));

      if (isSensitive) {
        sanitized[entry.key.toString()] = '[REDACTED]';
      } else if (value is Map) {
        sanitized[entry.key.toString()] = _sanitizeMap(value);
      } else if (value is List) {
        sanitized[entry.key.toString()] = value.map((item) {
          if (item is Map) {
            return _sanitizeMap(item);
          }
          return item;
        }).toList();
      } else {
        sanitized[entry.key.toString()] = value;
      }
    }

    return sanitized;
  }
}
