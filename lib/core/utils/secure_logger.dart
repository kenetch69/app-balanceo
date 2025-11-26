import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';

enum LogLevel { debug, info, warning, error }

class SecureLogger {
  static const String _name = 'FlutterTemplateBase';
  
  static void debug(String message, {Map<String, dynamic>? metadata, StackTrace? stackTrace}) {
    _log(LogLevel.debug, message, metadata: metadata, stackTrace: stackTrace);
  }
  
  static void info(String message, {Map<String, dynamic>? metadata, StackTrace? stackTrace}) {
    _log(LogLevel.info, message, metadata: metadata, stackTrace: stackTrace);
  }
  
  static void warning(String message, {Map<String, dynamic>? metadata, StackTrace? stackTrace}) {
    _log(LogLevel.warning, message, metadata: metadata, stackTrace: stackTrace);
  }
  
  static void error(String message, {Object? error, Map<String, dynamic>? metadata, StackTrace? stackTrace}) {
    _log(LogLevel.error, message, error: error, metadata: metadata, stackTrace: stackTrace);
  }
  
  static void _log(
    LogLevel level,
    String message, {
    Object? error,
    Map<String, dynamic>? metadata,
    StackTrace? stackTrace,
  }) {
    if (kDebugMode) {
      final timestamp = DateTime.now().toIso8601String();
      final levelStr = level.name.toUpperCase().padRight(7);
      final sanitizedMessage = _sanitizeMessage(message);
      final sanitizedMetadata = _sanitizeMetadata(metadata);
      
      final logMessage = '[$timestamp] $levelStr: $sanitizedMessage';
      final logMetadata = sanitizedMetadata.isNotEmpty ? ' | Metadata: $sanitizedMetadata' : '';
      
      developer.log(
        '$logMessage$logMetadata',
        name: _name,
        error: error,
        stackTrace: stackTrace,
        level: _getLogLevel(level),
      );
    }
  }
  
  static String _sanitizeMessage(String message) {
    return message
        .replaceAll(RegExp(r'token["\\s]*[:=]["\\s]*[a-zA-Z0-9._-]+', caseSensitive: false), 'token: [REDACTED]')
        .replaceAll(RegExp(r'password["\\s]*[:=]["\\s]*\\S+', caseSensitive: false), 'password: [REDACTED]')
        .replaceAll(RegExp(r'Bearer\\s+[a-zA-Z0-9._-]+', caseSensitive: false), 'Bearer [REDACTED]')
        .replaceAll(RegExp(r'\\..[\\\\/]'), '[PATH_FILTERED]');
  }
  
  static Map<String, dynamic> _sanitizeMetadata(Map<String, dynamic>? metadata) {
    if (metadata == null) return {};
    
    final sanitized = <String, dynamic>{};
    metadata.forEach((key, value) {
      final lowerKey = key.toLowerCase();
      if (lowerKey.contains('token') || lowerKey.contains('password') || lowerKey.contains('secret')) {
        sanitized[key] = value is String ? '${value.substring(0, 4)}***' : '[REDACTED]';
      } else {
        sanitized[key] = value;
      }
    });
    return sanitized;
  }
  
  static int _getLogLevel(LogLevel level) {
    switch (level) {
      case LogLevel.debug:
        return 500;
      case LogLevel.info:
        return 800;
      case LogLevel.warning:
        return 900;
      case LogLevel.error:
        return 1000;
    }
  }
}