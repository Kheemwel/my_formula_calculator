import 'package:flutter_test/flutter_test.dart';
import 'package:my_formula_calculator/core/math/formula_evaluator.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/formula.dart';

void main() {
  late FormulaEvaluator evaluator;

  setUp(() {
    evaluator = FormulaEvaluator();
  });

  group('FormulaEvaluator', () {
    test('should evaluate a simple expression correctly', () {
      const output = OutputParameter(name: 'Result', expression: 'a + b');
      final inputs = [
        const InputParameter(variableName: 'a', displayName: 'A', defaultValue: 10),
        const InputParameter(variableName: 'b', displayName: 'B', defaultValue: 5),
      ];

      final result = evaluator.evaluate(output: output, inputs: inputs, constants: []);

      expect(result, 15.0);
    });

    test('should use provided input values over default values', () {
      const output = OutputParameter(name: 'Result', expression: 'a * b');
      final inputs = [
        const InputParameter(variableName: 'a', displayName: 'A', defaultValue: 10),
        const InputParameter(variableName: 'b', displayName: 'B', defaultValue: 5),
      ];
      final inputValues = {'a': 2.0, 'b': 3.0};

      final result = evaluator.evaluate(
        output: output,
        inputs: inputs,
        constants: [],
        inputValues: inputValues,
      );

      expect(result, 6.0);
    });

    test('should handle constants correctly', () {
      const output = OutputParameter(name: 'Result', expression: 'r * k');
      final inputs = [
        const InputParameter(variableName: 'r', displayName: 'Radius', defaultValue: 10),
      ];
      final constants = [
        const ConstantParameter(variableName: 'k', displayName: 'K', value: 3.14),
      ];

      final result = evaluator.evaluate(
        output: output,
        inputs: inputs,
        constants: constants,
      );

      expect(result, closeTo(31.4, 0.0001));
    });

    test('should evaluate complex expressions with MIN and MAX', () {
      const output = OutputParameter(name: 'Result', expression: 'MIN(a, MAX(b, c))');
      final inputs = [
        const InputParameter(variableName: 'a', displayName: 'A', defaultValue: 10),
        const InputParameter(variableName: 'b', displayName: 'B', defaultValue: 20),
        const InputParameter(variableName: 'c', displayName: 'C', defaultValue: 15),
      ];

      final result = evaluator.evaluate(output: output, inputs: inputs, constants: []);
      expect(result, 10.0);
    });

    test('should evaluate ROUND correctly', () {
      const output = OutputParameter(name: 'Result', expression: 'ROUND(1.555, 2)');
      final result = evaluator.evaluate(output: output, inputs: [], constants: []);
      expect(result, 1.56);
    });

    test('should be case-insensitive for functions', () {
      const output = OutputParameter(name: 'Result', expression: 'sin(0) + COS(0)');
      final result = evaluator.evaluate(output: output, inputs: [], constants: []);
      expect(result, 1.0);
    });

    test('should throw exception for division by zero', () {
      const output = OutputParameter(name: 'Result', expression: '10 / 0');
      
      expect(
        () => evaluator.evaluate(output: output, inputs: [], constants: []),
        throwsException,
      );
    });

    test('should throw exception for undefined variables', () {
      const output = OutputParameter(name: 'Result', expression: 'x + y');
      final inputs = [
        const InputParameter(variableName: 'x', displayName: 'X', defaultValue: 10),
      ];

      expect(
        () => evaluator.evaluate(output: output, inputs: inputs, constants: []),
        throwsException,
      );
    });

    test('validate should return true for valid expressions', () {
      final isValid = evaluator.validate('x * 2 + y', ['x', 'y']);
      expect(isValid, true);
    });

    test('should evaluate comparison operators', () {
      const output = OutputParameter(name: 'Result', expression: '10 > 5');
      final result = evaluator.evaluate(output: output, inputs: [], constants: []);
      expect(result, 1.0); // 1.0 is TRUE in eval_ex
    });

    test('should evaluate complex logical expressions', () {
      const output = OutputParameter(name: 'Result', expression: '(10 > 5) && (2 < 1)');
      final result = evaluator.evaluate(output: output, inputs: [], constants: []);
      expect(result, 0.0); // 0.0 is FALSE
    });

    test('should evaluate equality correctly', () {
      const output = OutputParameter(name: 'Result', expression: '10 == 10');
      final result = evaluator.evaluate(output: output, inputs: [], constants: []);
      expect(result, 1.0);
    });

    test('validate should return true for valid functions', () {
      final isValid = evaluator.validate('sqrt(max(1,2))', []);
      expect(isValid, true);
    });

    test('validate should return false for invalid syntax', () {
      final isValid = evaluator.validate('x * / y', ['x', 'y']);
      expect(isValid, false);
    });

    test('should evaluate built-in constants PI and e', () {
      const output = OutputParameter(name: 'Result', expression: 'PI + e');
      final result = evaluator.evaluate(output: output, inputs: [], constants: []);
      expect(result, closeTo(3.14159 + 2.71828, 0.0001));
    });
  });
}
