import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:my_formula_calculator/core/math/formula_evaluator.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/calculation.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/formula.dart';
import 'package:my_formula_calculator/features/formula/domain/repositories/formula_repository.dart';
import 'package:my_formula_calculator/features/formula_calculator/presentation/bloc/formula_calculator_bloc.dart';
import 'package:my_formula_calculator/features/formula_calculator/presentation/bloc/formula_calculator_event.dart';
import 'package:my_formula_calculator/features/formula_calculator/presentation/bloc/formula_calculator_state.dart';

class MockFormulaEvaluator extends Mock implements FormulaEvaluator {}
class MockFormulaRepository extends Mock implements FormulaRepository {}
class FakeCalculation extends Fake implements Calculation {}
class FakeOutputParameter extends Fake implements OutputParameter {}

void main() {
  late MockFormulaEvaluator mockEvaluator;
  late MockFormulaRepository mockRepository;
  late Formula tFormula;

  setUpAll(() {
    registerFallbackValue(FakeCalculation());
    registerFallbackValue(FakeOutputParameter());
  });

  setUp(() {
    mockEvaluator = MockFormulaEvaluator();
    mockRepository = MockFormulaRepository();
    tFormula = Formula(
      id: '1',
      title: 'Test Formula',
      emoji: '🧪',
      createdAt: DateTime.now(),
      lastModified: DateTime.now(),
      inputs: [
        const InputParameter(variableName: 'x', displayName: 'X', defaultValue: 0.0, unit: ''),
      ],
      outputs: [
        const OutputParameter(name: 'Result', expression: 'x * 2', unit: ''),
      ],
    );

    when(() => mockEvaluator.evaluate(
      output: any(named: 'output'),
      inputs: any(named: 'inputs'),
      constants: any(named: 'constants'),
      inputValues: any(named: 'inputValues'),
    )).thenReturn(10.0);

    when(() => mockRepository.saveCalculation(any()))
        .thenAnswer((_) async => const Right(null));
  });

  group('FormulaCalculatorBloc', () {
    test('initial state formula id is empty', () async {
      final bloc = FormulaCalculatorBloc(mockEvaluator, mockRepository);
      expect(bloc.state.formula.id, '');
      await bloc.close();
    });

    blocTest<FormulaCalculatorBloc, FormulaCalculatorState>(
      'should emit states with updated results INSTANTLY when input changes',
      build: () => FormulaCalculatorBloc(mockEvaluator, mockRepository),
      act: (bloc) => bloc
        ..add(FormulaCalculatorEvent.started(tFormula))
        ..add(const FormulaCalculatorEvent.inputValueChanged('x', 5.0)),
      expect: () => [
        // One emission for 'Started'
        isA<FormulaCalculatorState>()
            .having((s) => s.formula.id, 'id', '1')
            .having((s) => s.results['Result'], 'initial result', 10.0),
        // One emission for 'InputValueChanged'
        isA<FormulaCalculatorState>()
            .having((s) => s.inputValues['x'], 'x updated', 5.0)
            .having((s) => s.results['Result'], 'result updated', 10.0),
      ],
      verify: (_) {
        verify(() => mockEvaluator.evaluate(
          output: any(named: 'output'),
          inputs: any(named: 'inputs'),
          constants: any(named: 'constants'),
          inputValues: any(named: 'inputValues'),
        )).called(2);
      },
    );

    blocTest<FormulaCalculatorBloc, FormulaCalculatorState>(
      'should NOT save history if isPreview is true',
      build: () => FormulaCalculatorBloc(mockEvaluator, mockRepository),
      act: (bloc) => bloc
        ..add(FormulaCalculatorEvent.started(tFormula, isPreview: true))
        ..add(const FormulaCalculatorEvent.recordRequested()),
      verify: (_) {
        verifyNever(() => mockRepository.saveCalculation(any()));
      },
    );

    blocTest<FormulaCalculatorBloc, FormulaCalculatorState>(
      'should save history when RecordRequested is received and NOT in preview',
      build: () => FormulaCalculatorBloc(mockEvaluator, mockRepository),
      act: (bloc) => bloc
        ..add(FormulaCalculatorEvent.started(tFormula, isPreview: false))
        ..add(const FormulaCalculatorEvent.recordRequested()),
      verify: (_) {
        verify(() => mockRepository.saveCalculation(any())).called(1);
      },
    );
  });
}
