import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/formula.dart';

part 'formula_calculator_event.freezed.dart';

@freezed
class FormulaCalculatorEvent with _$FormulaCalculatorEvent {
  const factory FormulaCalculatorEvent.started(Formula formula, {@Default(false) bool isPreview}) = Started;
  const factory FormulaCalculatorEvent.inputValueChanged(String variableName, double value) = InputValueChanged;
  const factory FormulaCalculatorEvent.recordRequested() = RecordRequested;
}
