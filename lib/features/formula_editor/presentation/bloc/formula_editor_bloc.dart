import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:my_formula_calculator/core/math/formula_evaluator.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/formula.dart';
import 'package:my_formula_calculator/features/formula/domain/repositories/formula_repository.dart';
import 'package:my_formula_calculator/features/formula_editor/presentation/bloc/formula_editor_event.dart';
import 'package:my_formula_calculator/features/formula_editor/presentation/bloc/formula_editor_state.dart';

@injectable
class FormulaEditorBloc extends Bloc<FormulaEditorEvent, FormulaEditorState> {
  final FormulaRepository _repository;
  final FormulaEvaluator _evaluator;

  FormulaEditorBloc(
    this._repository,
    this._evaluator,
  ) : super(FormulaEditorState.initial()) {
    on<Started>(_onStarted);
    on<TitleChanged>(_onTitleChanged);
    on<EmojiChanged>(_onEmojiChanged);
    on<DescriptionChanged>(_onDescriptionChanged);
    on<InputAdded>(_onInputAdded);
    on<InputRemoved>(_onInputRemoved);
    on<InputUpdated>(_onInputUpdated);
    on<ConstantAdded>(_onConstantAdded);
    on<ConstantRemoved>(_onConstantRemoved);
    on<ConstantUpdated>(_onConstantUpdated);
    on<OutputAdded>(_onOutputAdded);
    on<OutputRemoved>(_onOutputRemoved);
    on<OutputUpdated>(_onOutputUpdated);
    on<Reordered>(_onReordered);
    on<SavePressed>(_onSavePressed);
  }

  void _onStarted(Started event, Emitter<FormulaEditorState> emit) {
    if (event.initialFormula != null) {
      emit(state.copyWith(
        formula: event.initialFormula!,
        isNew: false,
      ));
    } else {
      emit(FormulaEditorState.initial());
    }
  }

  void _onTitleChanged(TitleChanged event, Emitter<FormulaEditorState> emit) {
    emit(state.copyWith(
      formula: state.formula.copyWith(title: event.title),
      errorMessage: null,
    ));
  }

  void _onDescriptionChanged(DescriptionChanged event, Emitter<FormulaEditorState> emit) {
    emit(state.copyWith(
      formula: state.formula.copyWith(description: event.description),
      errorMessage: null,
    ));
  }

  void _onEmojiChanged(EmojiChanged event, Emitter<FormulaEditorState> emit) {
    emit(state.copyWith(
      formula: state.formula.copyWith(emoji: event.emoji),
      errorMessage: null,
    ));
  }

  void _onInputAdded(InputAdded event, Emitter<FormulaEditorState> emit) {
    final inputs = List<InputParameter>.from(state.formula.inputs);
    inputs.add(InputParameter(
      variableName: 'var${inputs.length + 1}',
      displayName: 'Input ${inputs.length + 1}',
    ));
    emit(state.copyWith(
      formula: state.formula.copyWith(inputs: inputs),
      errorMessage: null,
    ));
  }

  void _onInputRemoved(InputRemoved event, Emitter<FormulaEditorState> emit) {
    final inputs = List<InputParameter>.from(state.formula.inputs);
    inputs.removeAt(event.index);
    emit(state.copyWith(
      formula: state.formula.copyWith(inputs: inputs),
      errorMessage: null,
    ));
  }

  void _onInputUpdated(InputUpdated event, Emitter<FormulaEditorState> emit) {
    final inputs = List<InputParameter>.from(state.formula.inputs);
    inputs[event.index] = event.input;
    emit(state.copyWith(
      formula: state.formula.copyWith(inputs: inputs),
      errorMessage: null,
    ));
  }

  void _onConstantAdded(ConstantAdded event, Emitter<FormulaEditorState> emit) {
    final constants = List<ConstantParameter>.from(state.formula.constants);
    constants.add(ConstantParameter(
      variableName: 'c${constants.length + 1}',
      displayName: 'Constant ${constants.length + 1}',
      value: 0.0,
    ));
    emit(state.copyWith(
      formula: state.formula.copyWith(constants: constants),
      errorMessage: null,
    ));
  }

  void _onConstantRemoved(ConstantRemoved event, Emitter<FormulaEditorState> emit) {
    final constants = List<ConstantParameter>.from(state.formula.constants);
    constants.removeAt(event.index);
    emit(state.copyWith(
      formula: state.formula.copyWith(constants: constants),
      errorMessage: null,
    ));
  }

  void _onConstantUpdated(ConstantUpdated event, Emitter<FormulaEditorState> emit) {
    final constants = List<ConstantParameter>.from(state.formula.constants);
    constants[event.index] = event.constant;
    emit(state.copyWith(
      formula: state.formula.copyWith(constants: constants),
      errorMessage: null,
    ));
  }

  void _onOutputAdded(OutputAdded event, Emitter<FormulaEditorState> emit) {
    final outputs = List<OutputParameter>.from(state.formula.outputs);
    outputs.add(OutputParameter(
      name: 'Output ${outputs.length + 1}',
      expression: '',
    ));
    emit(state.copyWith(
      formula: state.formula.copyWith(outputs: outputs),
      errorMessage: null,
    ));
  }

  void _onOutputRemoved(OutputRemoved event, Emitter<FormulaEditorState> emit) {
    final outputs = List<OutputParameter>.from(state.formula.outputs);
    outputs.removeAt(event.index);
    emit(state.copyWith(
      formula: state.formula.copyWith(outputs: outputs),
      errorMessage: null,
    ));
  }

  void _onOutputUpdated(OutputUpdated event, Emitter<FormulaEditorState> emit) {
    final outputs = List<OutputParameter>.from(state.formula.outputs);
    outputs[event.index] = event.output;
    emit(state.copyWith(
      formula: state.formula.copyWith(outputs: outputs),
      errorMessage: null,
    ));
  }

  void _onReordered(Reordered event, Emitter<FormulaEditorState> emit) {
    var newIndex = event.newIndex;
    if (event.oldIndex < newIndex) {
      newIndex -= 1;
    }

    switch (event.type) {
      case ParameterType.input:
        final items = List<InputParameter>.from(state.formula.inputs);
        final item = items.removeAt(event.oldIndex);
        items.insert(newIndex, item);
        emit(state.copyWith(
          formula: state.formula.copyWith(inputs: items),
          errorMessage: null,
        ));
        break;
      case ParameterType.constant:
        final items = List<ConstantParameter>.from(state.formula.constants);
        final item = items.removeAt(event.oldIndex);
        items.insert(newIndex, item);
        emit(state.copyWith(
          formula: state.formula.copyWith(constants: items),
          errorMessage: null,
        ));
        break;
      case ParameterType.output:
        final items = List<OutputParameter>.from(state.formula.outputs);
        final item = items.removeAt(event.oldIndex);
        items.insert(newIndex, item);
        emit(state.copyWith(
          formula: state.formula.copyWith(outputs: items),
          errorMessage: null,
        ));
        break;
    }
  }

  Future<void> _onSavePressed(SavePressed event, Emitter<FormulaEditorState> emit) async {
    // Basic validation for mandatory fields
    if (state.formula.title.isEmpty ||
        state.formula.outputs.isEmpty ||
        state.formula.inputs.isEmpty) {
      emit(state.copyWith(
        showFieldErrors: true,
        errorMessage: null, // No snackbar for simple field errors
      ));
      return;
    }

    // Validate all outputs for empty expressions or invalid math
    final varNames = [
      ...state.formula.inputs.map((e) => e.variableName),
      ...state.formula.constants.map((e) => e.variableName),
    ];

    var hasExpressionError = false;
    for (final output in state.formula.outputs) {
      if (output.expression.isEmpty || !_evaluator.validate(output.expression, varNames)) {
        hasExpressionError = true;
        break;
      }
    }

    if (hasExpressionError) {
      emit(state.copyWith(
        showFieldErrors: true,
        errorMessage: null,
      ));
      return;
    }

    emit(state.copyWith(isSaving: true, errorMessage: null, showFieldErrors: false));

    final formulaToSave = state.formula.copyWith(
      lastModified: DateTime.now(),
      id: state.isNew ? DateTime.now().millisecondsSinceEpoch.toString() : state.formula.id,
    );

    final result = await _repository.saveFormula(formulaToSave);

    result.fold(
      (failure) => emit(state.copyWith(isSaving: false, errorMessage: failure.message)),
      (_) => emit(state.copyWith(isSaving: false, saveSuccess: true)),
    );
  }
}
