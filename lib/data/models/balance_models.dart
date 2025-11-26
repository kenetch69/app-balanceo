import 'package:freezed_annotation/freezed_annotation.dart';

part 'balance_models.freezed.dart';
part 'balance_models.g.dart';

@freezed
class BalanceRequest with _$BalanceRequest {
  const factory BalanceRequest({
    required String equation,
  }) = _BalanceRequest;

  factory BalanceRequest.fromJson(Map<String, dynamic> json) =>
      _$BalanceRequestFromJson(json);
}

@freezed
class BalanceResponse with _$BalanceResponse {
  const factory BalanceResponse({
    required String status,
    @JsonKey(name: 'original_equation') required String originalEquation,
    @JsonKey(name: 'balanced_equation_display') required String balancedEquationDisplay,
    required Map<String, int> coefficients,
    required String message,
  }) = _BalanceResponse;

  factory BalanceResponse.fromJson(Map<String, dynamic> json) =>
      _$BalanceResponseFromJson(json);
}