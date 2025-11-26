import 'dart:io';
import 'package:flutter/material.dart';
import '../utils/secure_logger.dart';
import 'app_exceptions.dart';
import '../../l10n/app_localizations.dart';

sealed class ErrorResult<T> {
  const ErrorResult();
}

class Success<T> extends ErrorResult<T> {
  final T data;
  const Success(this.data);
}

class Failure<T> extends ErrorResult<T> {
  final AppException exception;
  const Failure(this.exception);
}

class ErrorHandler {
  static AppException mapException(dynamic exception) {
    if (exception is SocketException) {
      return const NetworkException('NETWORK_ERROR');
    }
    
    if (exception is FormatException) {
      return const ValidationException('VALIDATION_ERROR');
    }
    
    final exceptionStr = exception.toString();
    if (exceptionStr.contains('HTTP 401')) {
      return const AuthException('AUTH_ERROR');
    }
    
    if (exceptionStr.contains('HTTP 403')) {
      return const AuthException('ACCESS_DENIED');
    }
    
    if (exceptionStr.contains('HTTP 404')) {
      return const ServerException('RESOURCE_NOT_FOUND');
    }
    
    if (exceptionStr.contains('HTTP 500')) {
      return const ServerException('SERVER_ERROR');
    }
    
    return const UnknownException('UNKNOWN_ERROR');
  }
  
  static void handleError(AppException error, {StackTrace? stackTrace}) {
    SecureLogger.error(
      'Error: ${error.code} - ${error.message}',
      error: error,
      metadata: {
        'error_code': error.code,
        'error_type': error.runtimeType.toString(),
      },
      stackTrace: stackTrace,
    );
  }
  
  static String getErrorMessage(BuildContext context, AppException error) {
    final l10n = AppLocalizations.of(context)!;
    
    switch (error.message) {
      case 'NETWORK_ERROR':
        return l10n.networkError;
      case 'AUTH_ERROR':
        return l10n.invalidCredentials;
      case 'ACCESS_DENIED':
        return l10n.accessDenied;
      case 'VALIDATION_ERROR':
        return l10n.validationError;
      case 'RESOURCE_NOT_FOUND':
        return l10n.resourceNotFound;
      case 'SERVER_ERROR':
        return l10n.serverError;
      case 'UNKNOWN_ERROR':
        return l10n.unexpectedError;
      default:
        return l10n.unexpectedError;
    }
  }
}