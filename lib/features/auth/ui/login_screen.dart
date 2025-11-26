import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/widgets/buttons/primary_button.dart';
import '../provider/login_provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../l10n/app_localizations.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  static const double _maxWidth = 400.0;
  static const double _padding = 24.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loginState = ref.watch(loginProvider);
    final loginNotifier = ref.read(loginProvider.notifier);
    
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        child: Center(
          child: SingleChildScrollView(
            child: Container(
              constraints: const BoxConstraints(maxWidth: _maxWidth),
              margin: const EdgeInsets.all(_padding),
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: context.theme.appColors.coal.withValues(alpha: 0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                _buildHeader(context),
                const SizedBox(height: 48),
                if (loginState.errorMessage != null) ...[
                  _buildErrorMessage(context, loginState.errorMessage!),
                  const SizedBox(height: 16),
                ],
                _buildUsernameField(ref),
                const SizedBox(height: 16),
                _buildPasswordField(ref),
                const SizedBox(height: 32),
                _buildLoginButton(ref),
                const SizedBox(height: 16),
                _buildForgotPasswordButton(ref),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: context.theme.appColors.primary,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.flutter_dash,
            size: 48,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 24),
        Text(
          AppLocalizations.of(context)!.appTitle,
          textAlign: TextAlign.center,
          style: context.theme.appTextTheme.h1.copyWith(
            color: context.theme.appColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          AppLocalizations.of(context)!.appSubtitle,
          textAlign: TextAlign.center,
          style: context.theme.appTextTheme.cardSubtitle.copyWith(
            color: context.theme.appColors.grey600,
          ),
        ),
      ],
    );
  }

  Widget _buildErrorMessage(BuildContext context, String message) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.theme.appColors.customRed.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: context.theme.appColors.customRed.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.error_outline,
            color: context.theme.appColors.customRed,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: context.theme.appTextTheme.body1.copyWith(
                color: context.theme.appColors.customRed,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUsernameField(WidgetRef ref) {
    return Consumer(
      builder: (context, ref, _) {
        final loginState = ref.watch(loginProvider);
        final loginNotifier = ref.read(loginProvider.notifier);
        
        return TextFormField(
          initialValue: loginState.username,
          enabled: !loginState.isLoading,
          decoration: InputDecoration(
            labelText: AppLocalizations.of(context)!.username,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: context.theme.appColors.grey300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: context.theme.appColors.primary,
                width: 2,
              ),
            ),
            prefixIcon: Icon(
              Icons.person_outline,
              color: context.theme.appColors.grey600,
            ),
            filled: true,
            fillColor: context.theme.appColors.grey100,
          ),
          onChanged: loginNotifier.updateUsername,
        );
      },
    );
  }

  Widget _buildPasswordField(WidgetRef ref) {
    return Consumer(
      builder: (context, ref, _) {
        final loginState = ref.watch(loginProvider);
        final loginNotifier = ref.read(loginProvider.notifier);
        
        return TextFormField(
          initialValue: loginState.password,
          enabled: !loginState.isLoading,
          obscureText: loginState.obscurePassword,
          decoration: InputDecoration(
            labelText: AppLocalizations.of(context)!.password,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: context.theme.appColors.grey300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: context.theme.appColors.primary,
                width: 2,
              ),
            ),
            prefixIcon: Icon(
              Icons.lock_outline,
              color: context.theme.appColors.grey600,
            ),
            suffixIcon: IconButton(
              icon: Icon(
                loginState.obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                color: context.theme.appColors.grey600,
              ),
              onPressed: loginNotifier.togglePasswordVisibility,
            ),
            filled: true,
            fillColor: context.theme.appColors.grey100,
          ),
          onChanged: loginNotifier.updatePassword,
        );
      },
    );
  }

  Widget _buildLoginButton(WidgetRef ref) {
    return Consumer(
      builder: (context, ref, _) {
        final loginState = ref.watch(loginProvider);
        final loginNotifier = ref.read(loginProvider.notifier);
        
        return PrimaryButton(
          text: AppLocalizations.of(context)!.login,
          onPressed: () => loginNotifier.login(context),
          isLoading: loginState.isLoading,
        );
      },
    );
  }

  Widget _buildForgotPasswordButton(WidgetRef ref) {
    return Consumer(
      builder: (context, ref, _) {
        final loginState = ref.watch(loginProvider);
        final loginNotifier = ref.read(loginProvider.notifier);
        
        return TextButton(
          onPressed: loginState.isLoading ? null : loginNotifier.forgotPassword,
          style: TextButton.styleFrom(
            foregroundColor: context.theme.appColors.primary,
          ),
          child: Text(
            AppLocalizations.of(context)!.forgotPassword,
            style: context.theme.appTextTheme.linkTextLabel,
          ),
        );
      },
    );
  }
}