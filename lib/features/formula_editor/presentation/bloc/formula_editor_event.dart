import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/formula.dart';

part 'formula_editor_event.freezed.dart';

@freezed
class FormulaEditorEvent with _$FormulaEditorEvent {
  const factory FormulaEditorEvent.started(Formula? initialFormula) = Started;
  
  const factory FormulaEditorEvent.titleChanged(String title) = TitleChanged;
  const factory FormulaEditorEvent.descriptionChanged(String description) = DescriptionChanged;
  const factory FormulaEditorEvent.emojiChanged(String emoji) = EmojiChanged;
  
  const factory FormulaEditorEvent.inputAdded() = InputAdded;
  const factory FormulaEditorEvent.inputRemoved(int index) = InputRemoved;
  const factory FormulaEditorEvent.inputUpdated(int index, InputParameter input) = InputUpdated;
  
  const factory FormulaEditorEvent.constantAdded() = ConstantAdded;
  const factory FormulaEditorEvent.constantRemoved(int index) = ConstantRemoved;
  const factory FormulaEditorEvent.constantUpdated(int index, ConstantParameter constant) = ConstantUpdated;
  
  const factory FormulaEditorEvent.outputAdded() = OutputAdded;
  const factory FormulaEditorEvent.outputRemoved(int index) = OutputRemoved;
  const factory FormulaEditorEvent.outputUpdated(int index, OutputParameter output) = OutputUpdated;
  
  const factory FormulaEditorEvent.reordered(int oldIndex, int newIndex, ParameterType type) = Reordered;
  
  const factory FormulaEditorEvent.savePressed() = SavePressed;
}

enum ParameterType { input, constant, output }
