import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/formula.dart';

part 'formula_calculator_state.freezed.dart';

@freezed
abstract class FormulaCalculatorState with _$FormulaCalculatorState {
  const factory FormulaCalculatorState({
    required Formula formula,
    required Map<String, double> inputValues,
    required Map<String, double> results,
    @Default(false) bool isPreview,
    @Default(false) bool isSaving,
    @Default(false) bool saveCompleted,
    String? errorMessage,
  }) = _FormulaCalculatorState;

  factory FormulaCalculatorState.initial() => FormulaCalculatorState(
    formula: Formula(
      id: '',
      title: '',
      emoji: '',
      createdAt: DateTime.now(),
      lastModified: DateTime.now(),
    ),
    inputValues: {},
    results: {},
  );
}
