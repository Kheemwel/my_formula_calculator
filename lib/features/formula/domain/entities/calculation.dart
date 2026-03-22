import 'package:freezed_annotation/freezed_annotation.dart';

part 'calculation.freezed.dart';
part 'calculation.g.dart';

@freezed
abstract class Calculation with _$Calculation {
  const factory Calculation({
    required String id,
    required String formulaId,
    required String formulaTitle,
    required DateTime timestamp,
    required List<CalculationInput> inputs,
    required List<CalculationResult> results,
  }) = _Calculation;

  factory Calculation.fromJson(Map<String, dynamic> json) =>
      _$CalculationFromJson(json);
}

@freezed
abstract class CalculationInput with _$CalculationInput {
  const factory CalculationInput({
    required String name,
    required double value,
    @Default('') String unit,
  }) = _CalculationInput;

  factory CalculationInput.fromJson(Map<String, dynamic> json) =>
      _$CalculationInputFromJson(json);
}

@freezed
abstract class CalculationResult with _$CalculationResult {
  const factory CalculationResult({
    required String name,
    @Default('') String expression,
    required double value,
    @Default('') String unit,
  }) = _CalculationResult;

  factory CalculationResult.fromJson(Map<String, dynamic> json) =>
      _$CalculationResultFromJson(json);
}
