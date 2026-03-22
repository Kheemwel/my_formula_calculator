import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:uuid/uuid.dart';
import 'package:my_formula_calculator/core/math/formula_evaluator.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/formula.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/calculation.dart';
import 'package:my_formula_calculator/features/formula/domain/repositories/formula_repository.dart';
import 'package:my_formula_calculator/features/formula_calculator/presentation/bloc/formula_calculator_event.dart';
import 'package:my_formula_calculator/features/formula_calculator/presentation/bloc/formula_calculator_state.dart';


@injectable
class FormulaCalculatorBloc extends Bloc<FormulaCalculatorEvent, FormulaCalculatorState> {
  final FormulaEvaluator _evaluator;
  final FormulaRepository _formulaRepository;

  FormulaCalculatorBloc(this._evaluator, this._formulaRepository) : super(FormulaCalculatorState.initial()) {
    on<Started>(_onStarted);
    on<InputValueChanged>(_onInputValueChanged);
    on<RecordRequested>(_onRecordRequested);
  }

  void _onStarted(Started event, Emitter<FormulaCalculatorState> emit) {
    final initialValues = <String, double>{};
    for (final input in event.formula.inputs) {
      initialValues[input.variableName] = input.defaultValue;
    }

    final results = _calculateValues(event.formula, initialValues);
    emit(state.copyWith(
      formula: event.formula,
      isPreview: event.isPreview,
      inputValues: initialValues,
      results: results,
      errorMessage: null,
    ));
  }

  void _onInputValueChanged(InputValueChanged event, Emitter<FormulaCalculatorState> emit) {
    final updatedValues = Map<String, double>.from(state.inputValues);
    updatedValues[event.variableName] = event.value;

    final results = _calculateValues(state.formula, updatedValues);
    emit(state.copyWith(
      inputValues: updatedValues,
      results: results,
    ));
  }

  Map<String, double> _calculateValues(Formula formula, Map<String, double> inputValues) {
    final results = <String, double>{};
    for (final output in formula.outputs) {
      try {
        final result = _evaluator.evaluate(
          output: output,
          inputs: formula.inputs,
          constants: formula.constants,
          inputValues: inputValues,
        );
        results[output.name] = result;
      } catch (e) {
        // We might want to pass error here too, but for results map we just skip or use 0
      }
    }
    return results;
  }


  Future<void> _onRecordRequested(RecordRequested event, Emitter<FormulaCalculatorState> emit) async {
    if (!state.isPreview && state.errorMessage == null && state.results.isNotEmpty) {
      emit(state.copyWith(isSaving: true));
      
      final calculation = Calculation(
        id: const Uuid().v4(),
        formulaId: state.formula.id,
        formulaTitle: state.formula.title,
        timestamp: DateTime.now(),
        inputs: state.formula.inputs.map((input) => CalculationInput(
          name: input.displayName.isEmpty ? input.variableName : input.displayName,
          value: state.inputValues[input.variableName] ?? 0.0,
          unit: input.unit,
        )).toList(),
        results: state.formula.outputs.map((out) => CalculationResult(
          name: out.name,
          expression: out.expression,
          value: state.results[out.name] ?? 0.0,
          unit: out.unit,
        )).toList(),
      );
      
      await _formulaRepository.saveCalculation(calculation);
      
      emit(state.copyWith(isSaving: false, saveCompleted: true));
    } else {
      // Just mark as completed if we don't need to save
      emit(state.copyWith(saveCompleted: true));
    }
  }
}
