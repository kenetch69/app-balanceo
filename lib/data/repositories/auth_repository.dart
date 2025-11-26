import '../network/api_client.dart';
import '../models/auth_models.dart';
import '../../core/error_handling/error_handler.dart';
import '../../core/error_handling/app_exceptions.dart';
import '../../core/utils/secure_logger.dart';

class AuthRepository {
  final ApiClient _apiClient = ApiClient();

  Future<ErrorResult<AuthResponse>> login(AuthRequest request) async {
    try {
      SecureLogger.info('Attempting login for user: ${request.username}');
      
      final response = await _apiClient.post('/auth/login', request.toJson());
      final authResponse = AuthResponse.fromJson(response);
      
      // Set token for future requests
      _apiClient.setToken(authResponse.token);
      
      SecureLogger.info('Login successful');
      return Success(authResponse);
    } catch (e) {
      final exception = ErrorHandler.mapException(e);
      ErrorHandler.handleError(exception);
      return Failure(exception);
    }
  }

  Future<void> logout() async {
    try {
      await _apiClient.post('/auth/logout', {});
    } catch (e) {
      SecureLogger.warning('Logout request failed, clearing local session anyway');
    } finally {
      _apiClient.clearToken();
      SecureLogger.info('User logged out');
    }
  }
}