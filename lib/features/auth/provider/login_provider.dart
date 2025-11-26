import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../data/models/auth_models.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../core/error_handling/error_handler.dart';
import '../../../core/utils/secure_logger.dart';
import '../../../l10n/app_localizations.dart';

part 'login_provider.freezed.dart';

@freezed
class LoginState with _$LoginState {
  const factory LoginState({
    @Default('') String username,
    @Default('') String password,
    @Default(false) bool isLoading,
    @Default(true) bool obscurePassword,
    String? errorMessage,
  }) = _LoginState;
}

class LoginNotifier extends StateNotifier<LoginState> {
  LoginNotifier(this._authRepository) : super(const LoginState());

  final AuthRepository _authRepository;

  void updateUsername(String username) {
    state = state.copyWith(username: username, errorMessage: null);
  }

  void updatePassword(String password) {
    state = state.copyWith(password: password, errorMessage: null);
  }

  void togglePasswordVisibility() {
    state = state.copyWith(obscurePassword: !state.obscurePassword);
  }

  String? validateUsername(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (state.username.isEmpty) {
      return l10n.usernameRequired;
    }
    return null;
  }

  String? validatePassword(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (state.password.isEmpty) {
      return l10n.passwordRequired;
    }
    return null;
  }

  Future<void> login(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    
    // Validate fields
    final usernameError = validateUsername(context);
    final passwordError = validatePassword(context);
    
    if (usernameError != null || passwordError != null) {
      state = state.copyWith(
        errorMessage: usernameError ?? passwordError,
      );
      return;
    }

    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      final request = AuthRequest(
        username: state.username,
        password: state.password,
      );

      final result = await _authRepository.login(request);

      switch (result) {
        case Success<AuthResponse>():
          SecureLogger.info('Login successful, navigating to balance screen');
          if (context.mounted) {
            Navigator.of(context).pushReplacementNamed('/balance');
          }
          break;
        case Failure<AuthResponse>():
          final errorMessage = ErrorHandler.getErrorMessage(context, result.exception);
          state = state.copyWith(errorMessage: errorMessage);
          break;
      }
    } catch (e) {
      SecureLogger.error('Unexpected error during login', error: e);
      state = state.copyWith(errorMessage: l10n.unexpectedError);
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  void forgotPassword() {
    SecureLogger.info('Forgot password requested');
    // TODO: Implement forgot password functionality
  }
}

final loginProvider = StateNotifierProvider<LoginNotifier, LoginState>((ref) {
  return LoginNotifier(AuthRepository());
});