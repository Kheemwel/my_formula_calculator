import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:my_formula_calculator/core/math/formula_evaluator.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/formula.dart';
import 'package:my_formula_calculator/features/formula/domain/repositories/formula_repository.dart';
import 'package:my_formula_calculator/features/formula_editor/presentation/bloc/formula_editor_bloc.dart';
import 'package:my_formula_calculator/features/formula_editor/presentation/bloc/formula_editor_event.dart';
import 'package:my_formula_calculator/features/formula_editor/presentation/bloc/formula_editor_state.dart';

class MockFormulaRepository extends Mock implements FormulaRepository {}
class MockFormulaEvaluator extends Mock implements FormulaEvaluator {}

void main() {
  late FormulaEditorBloc bloc;
  late MockFormulaRepository mockRepository;
  late MockFormulaEvaluator mockEvaluator;

  setUp(() {
    mockRepository = MockFormulaRepository();
    mockEvaluator = MockFormulaEvaluator();
    bloc = FormulaEditorBloc(mockRepository, mockEvaluator);
    
    registerFallbackValue(
      Formula(
        id: '1',
        title: 'Test',
        emoji: '🧪',
        createdAt: DateTime.now(),
        lastModified: DateTime.now(),
        inputs: [],
        constants: [],
        outputs: [],
      ),
    );
  });

  tearDown(() async {
    await bloc.close();
  });

  group('FormulaEditorBloc Validation Flow', () {
    blocTest<FormulaEditorBloc, FormulaEditorState>(
      'should set showFieldErrors to true and errorMessage to null when title is empty on save',
      build: () => bloc,
      act: (bloc) => bloc.add(const FormulaEditorEvent.savePressed()),
      expect: () => [
        isA<FormulaEditorState>().having((s) => s.showFieldErrors, 'showFieldErrors', true)
                                .having((s) => s.errorMessage, 'errorMessage', isNull),
      ],
    );

    blocTest<FormulaEditorBloc, FormulaEditorState>(
      'should clear errorMessage when title is changed after error',
      build: () => bloc,
      seed: () => FormulaEditorState.initial().copyWith(errorMessage: 'Some Error'),
      act: (bloc) => bloc.add(const FormulaEditorEvent.titleChanged('New Title')),
      expect: () => [
        isA<FormulaEditorState>().having((s) => s.formula.title, 'title', 'New Title')
                                .having((s) => s.errorMessage, 'errorMessage', isNull),
      ],
    );

    blocTest<FormulaEditorBloc, FormulaEditorState>(
      'should set showFieldErrors: true when no inputs or outputs on save',
      build: () => bloc,
      seed: () => FormulaEditorState.initial().copyWith(
        formula: Formula(
          id: '1',
          title: 'Valid Title',
          emoji: '🧪',
          createdAt: DateTime.now(),
          lastModified: DateTime.now(),
        ),
      ),
      act: (bloc) => bloc.add(const FormulaEditorEvent.savePressed()),
      expect: () => [
        isA<FormulaEditorState>().having((s) => s.showFieldErrors, 'showFieldErrors', true)
                                .having((s) => s.errorMessage, 'errorMessage', isNull),
      ],
    );

    blocTest<FormulaEditorBloc, FormulaEditorState>(
      'should set showFieldErrors: true when output expression is invalid',
      build: () {
        when(() => mockEvaluator.validate(any(), any())).thenReturn(false);
        return bloc;
      },
      seed: () => FormulaEditorState.initial().copyWith(
        formula: Formula(
          id: '1',
          title: 'Valid Title',
          emoji: '🧪',
          createdAt: DateTime.now(),
          lastModified: DateTime.now(),
          inputs: [const InputParameter(variableName: 'x', displayName: 'X')],
          outputs: [const OutputParameter(name: 'Out', expression: 'invalid')],
        ),
      ),
      act: (bloc) => bloc.add(const FormulaEditorEvent.savePressed()),
      expect: () => [
        isA<FormulaEditorState>().having((s) => s.showFieldErrors, 'showFieldErrors', true)
                                .having((s) => s.errorMessage, 'errorMessage', isNull),
      ],
    );
    
    blocTest<FormulaEditorBloc, FormulaEditorState>(
      'should clear errorMessage when adding input/output parameter',
      build: () => bloc,
      seed: () => FormulaEditorState.initial().copyWith(errorMessage: 'Field error'),
      act: (bloc) {
        bloc.add(const FormulaEditorEvent.inputAdded());
      },
      expect: () => [
        isA<FormulaEditorState>().having((s) => s.errorMessage, 'errorMessage', isNull),
      ],
    );
  });
}
