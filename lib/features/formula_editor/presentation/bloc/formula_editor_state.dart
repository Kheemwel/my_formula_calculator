import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/formula.dart';

part 'formula_editor_state.freezed.dart';

@freezed
abstract class FormulaEditorState with _$FormulaEditorState {
  const factory FormulaEditorState({
    required Formula formula,
    required bool isSaving,
    required bool isNew,
    String? errorMessage,
    required bool showFieldErrors,
    required bool saveSuccess,
  }) = _FormulaEditorState;

  factory FormulaEditorState.initial() => FormulaEditorState(
    formula: Formula(
      id: '',
      title: '',
      emoji: '🧪',
      createdAt: DateTime.now(),
      lastModified: DateTime.now(),
      inputs: [],
      constants: [],
      outputs: [],
    ),
    isSaving: false,
    isNew: true,
    showFieldErrors: false,
    saveSuccess: false,
  );
}
