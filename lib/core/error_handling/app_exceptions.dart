sealed class AppException implements Exception {
  const AppException(this.message, this.code);
  
  final String message;
  final String code;
}

class NetworkException extends AppException {
  const NetworkException(String message) : super(message, 'NETWORK_ERROR');
}

class AuthException extends AppException {
  const AuthException(String message) : super(message, 'AUTH_ERROR');
}

class ValidationException extends AppException {
  const ValidationException(String message) : super(message, 'VALIDATION_ERROR');
}

class ServerException extends AppException {
  const ServerException(String message) : super(message, 'SERVER_ERROR');
}

class UnknownException extends AppException {
  const UnknownException(String message) : super(message, 'UNKNOWN_ERROR');
}