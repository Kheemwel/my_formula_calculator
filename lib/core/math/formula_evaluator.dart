import 'package:eval_ex/expression.dart';
import 'package:injectable/injectable.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/formula.dart';

@lazySingleton
class FormulaEvaluator {
  /// Evaluates a single [OutputParameter] based on provided [inputs] and [constants].
  ///
  /// Returns the double result or throws an exception if the expression is invalid.
  double evaluate({
    required OutputParameter output,
    required List<InputParameter> inputs,
    required List<ConstantParameter> constants,
    Map<String, double>? inputValues,
  }) {
    try {
      final expression = Expression(output.expression);
      
      // Bind constants
      for (final constant in constants) {
        expression.setStringVariable(
          constant.variableName,
          constant.value.toString(),
        );
      }

      // Bind inputs
      for (final input in inputs) {
        final value = inputValues?[input.variableName] ?? input.defaultValue;
        expression.setStringVariable(input.variableName, value.toString());
      }

      final result = expression.eval();
      
      if (result == null) {
        throw Exception('Calculation resulted in null');
      }

      final numResult = result.toDouble();

      if (numResult.isNaN || numResult.isInfinite) {
        throw Exception('Calculation result is invalid (NaN or Infinite)');
      }

      return numResult;
    } on Exception {
      rethrow;
    } catch (e) {
      throw Exception('Mathematical error: $e');
    }
  }

  /// Validates if an expression is syntactically correct and covers all used variables.
  ///
  /// Returns a boolean indicating validity.
  bool validate(String expressionStr, List<String> availableVariables) {
    if (expressionStr.trim().isEmpty) return false;
    try {
      final expression = Expression(expressionStr);
      for (final varName in availableVariables) {
        expression.setStringVariable(varName, '1');
      }
      expression.eval();
      return true;
    } catch (_) {
      return false;
    }
  }
}
