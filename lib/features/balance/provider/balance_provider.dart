import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../data/repositories/balance_repository.dart';
import '../../../data/models/balance_models.dart';
import '../../../core/error_handling/app_exceptions.dart';
import '../../../core/error_handling/error_handler.dart';

part 'balance_provider.freezed.dart';

@freezed
class BalanceState with _$BalanceState {
  const factory BalanceState({
    @Default(false) bool isLoading,
    String? errorMessage,
    BalanceResponse? result,
  }) = _BalanceState;
}

class BalanceNotifier extends StateNotifier<BalanceState> {
  BalanceNotifier() : super(const BalanceState());
  
  final _repository = BalanceRepository();

  Future<void> balanceEquation(String equation) async {
    if (equation.trim().isEmpty) {
      state = state.copyWith(errorMessage: 'Por favor ingresa una ecuación');
      return;
    }

    state = state.copyWith(isLoading: true, errorMessage: null, result: null);

    final request = BalanceRequest(equation: equation.trim());
    final result = await _repository.balanceEquation(request);

    switch (result) {
      case Success():
        state = state.copyWith(
          isLoading: false,
          result: result.data,
          errorMessage: null,
        );
      case Failure():
        state = state.copyWith(
          isLoading: false,
          errorMessage: _getErrorMessage(result.exception),
        );
    }
  }

  String _getErrorMessage(AppException exception) {
    switch (exception) {
      case NetworkException():
        return 'Error de conexión. Verifica tu internet.';
      case ServerException():
        return 'Error del servidor. Intenta más tarde.';
      case ValidationException():
        return 'Ecuación inválida. Verifica la sintaxis.';
      default:
        return 'Error inesperado. Intenta nuevamente.';
    }
  }

  void clearError() {
    state = state.copyWith(errorMessage: null);
  }
}

final balanceProvider = StateNotifierProvider<BalanceNotifier, BalanceState>((ref) {
  return BalanceNotifier();
});