import '../network/api_client.dart';
import '../models/balance_models.dart';
import '../../core/error_handling/error_handler.dart';
import '../../core/error_handling/app_exceptions.dart';
import '../../core/utils/secure_logger.dart';

class BalanceRepository {
  final ApiClient _apiClient = ApiClient();

  Future<ErrorResult<BalanceResponse>> balanceEquation(BalanceRequest request) async {
    try {
      SecureLogger.info('Balancing equation: ${request.equation}');
      
      final response = await _apiClient.post('/balance', request.toJson());
      final balanceResponse = BalanceResponse.fromJson(response);
      
      SecureLogger.info('Equation balanced successfully');
      return Success(balanceResponse);
    } catch (e) {
      final exception = ErrorHandler.mapException(e);
      ErrorHandler.handleError(exception);
      return Failure(exception);
    }
  }
}