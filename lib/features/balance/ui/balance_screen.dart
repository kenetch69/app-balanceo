import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors_extension.dart';
import '../../../shared/widgets/buttons/primary_button.dart';
import '../provider/balance_provider.dart';

class BalanceScreen extends ConsumerStatefulWidget {
  const BalanceScreen({super.key});

  @override
  ConsumerState<BalanceScreen> createState() => _BalanceScreenState();
}

class _BalanceScreenState extends ConsumerState<BalanceScreen> {
  final _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(balanceProvider);
    final colors = Theme.of(context).extension<AppColorsExtension>()!;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: const Text('Balanceador de Ecuaciones'),
        backgroundColor: colors.primary,
        foregroundColor: colors.onPrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                color: colors.surface,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Ingresa la ecuación química',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: colors.onSurface,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Ejemplo: Fe2O3 + C -> Fe + CO2',
                        style: TextStyle(
                          fontSize: 14,
                          color: colors.grey600,
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _controller,
                        decoration: InputDecoration(
                          hintText: 'Fe2O3 + C -> Fe + CO2',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          filled: true,
                          fillColor: colors.grey25,
                        ),
                        validator: (value) {
                          if (value?.trim().isEmpty ?? true) {
                            return 'Por favor ingresa una ecuación';
                          }
                          
                          // Regex para validar ecuación química (Parser-API)
                          final chemicalEquationRegex = RegExp(
                            r'^\s*([A-Z][a-z]?\d*)+\s*(?:\+\s*([A-Z][a-z]?\d*)+\s*)*\s*->\s*([A-Z][a-z]?\d*)+\s*(?:\+\s*([A-Z][a-z]?\d*)+\s*)*\s*$'
                          );
                          
                          if (!chemicalEquationRegex.hasMatch(value!)) {
                            return 'Formato inválido. Ejemplo: Fe2O3 + C -> Fe + CO2';
                          }
                          
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      PrimaryButton(
                        text: 'Balancear Ecuación',
                        onPressed: state.isLoading ? null : _balanceEquation,
                        isLoading: state.isLoading,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              if (state.errorMessage != null) _buildErrorCard(colors, state.errorMessage!),
              if (state.result != null) _buildResultCard(colors, state.result!),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildErrorCard(AppColorsExtension colors, String error) {
    return Card(
      color: colors.customRed.withOpacity(0.1),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Icon(Icons.error_outline, color: colors.customRed),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                error,
                style: TextStyle(color: colors.customRed, fontWeight: FontWeight.w500),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultCard(AppColorsExtension colors, result) {
    return Card(
      color: colors.surface,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.check_circle, color: colors.customGreen),
                const SizedBox(width: 8),
                Text(
                  'Ecuación Balanceada',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: colors.customGreen,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildEquationSection('Original:', result.originalEquation, colors),
            const SizedBox(height: 12),
            _buildEquationSection('Balanceada:', result.balancedEquationDisplay, colors),
            const SizedBox(height: 16),
            Text(
              'Coeficientes:',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: colors.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: result.coefficients.entries.map<Widget>((entry) {
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: colors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: colors.primary.withOpacity(0.3)),
                  ),
                  child: Text(
                    '${entry.key}: ${entry.value}',
                    style: TextStyle(
                      color: colors.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: colors.customGreen.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                result.message,
                style: TextStyle(
                  color: colors.customGreen,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEquationSection(String label, String equation, AppColorsExtension colors) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: colors.grey600,
          ),
        ),
        const SizedBox(height: 4),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: colors.grey25,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: colors.grey200),
          ),
          child: Text(
            equation,
            style: TextStyle(
              fontSize: 16,
              fontFamily: 'monospace',
              color: colors.onSurface,
            ),
          ),
        ),
      ],
    );
  }

  void _balanceEquation() {
    if (_formKey.currentState?.validate() ?? false) {
      ref.read(balanceProvider.notifier).balanceEquation(_controller.text);
    }
  }
}