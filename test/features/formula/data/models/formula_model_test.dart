import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:my_formula_calculator/features/formula/data/models/formula_model.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/formula.dart';

void main() {
  final tDateTime = DateTime.utc(2024, 1, 1);

  final tInputsJson = jsonEncode([
    {'variableName': 'x', 'displayName': 'X', 'defaultValue': 1.0, 'unit': 'm'},
  ]);
  final tConstantsJson = jsonEncode([
    {'variableName': 'pi', 'displayName': 'Pi', 'value': 3.14, 'unit': ''},
  ]);
  final tOutputsJson = jsonEncode([
    {'name': 'Result', 'expression': 'x * pi', 'unit': 'm'},
  ]);

  final tFormulaModel = FormulaModel(
    id: '1',
    title: 'Test Formula',
    description: 'Test Description',
    emoji: '🧪',
    createdAt: tDateTime,
    lastModified: tDateTime,
    isFavorite: false,
    inputsJson: tInputsJson,
    constantsJson: tConstantsJson,
    outputsJson: tOutputsJson,
  );

  final tFormula = Formula(
    id: '1',
    title: 'Test Formula',
    description: 'Test Description',
    emoji: '🧪',
    createdAt: tDateTime,
    lastModified: tDateTime,
    isFavorite: false,
    inputs: const [
      InputParameter(
        variableName: 'x',
        displayName: 'X',
        defaultValue: 1.0,
        unit: 'm',
      ),
    ],
    constants: const [
      ConstantParameter(
        variableName: 'pi',
        displayName: 'Pi',
        value: 3.14,
        unit: '',
      ),
    ],
    outputs: const [
      OutputParameter(
        name: 'Result',
        expression: 'x * pi',
        unit: 'm',
      ),
    ],
  );

  group('FormulaModel', () {
    group('fromEntity', () {
      test('should create a valid model from a Formula entity', () {
        final result = FormulaModel.fromEntity(tFormula);

        expect(result.id, tFormulaModel.id);
        expect(result.title, tFormulaModel.title);
        expect(result.description, tFormulaModel.description);
        expect(result.emoji, tFormulaModel.emoji);
        expect(result.isFavorite, tFormulaModel.isFavorite);
        // JSON content is encoded — compare decoded values
        expect(
          jsonDecode(result.inputsJson) as List,
          jsonDecode(tFormulaModel.inputsJson) as List,
        );
      });
    });

    group('toEntity', () {
      test('should create a valid Formula entity from model', () {
        final result = tFormulaModel.toEntity();

        expect(result.id, tFormula.id);
        expect(result.title, tFormula.title);
        expect(result.inputs.length, tFormula.inputs.length);
        expect(result.inputs.first.variableName, tFormula.inputs.first.variableName);
        expect(result.constants.first.value, tFormula.constants.first.value);
        expect(result.outputs.first.expression, tFormula.outputs.first.expression);
      });
    });

    group('fromEntity -> toEntity round-trip', () {
      test('should preserve all data through the full round-trip', () {
        final model = FormulaModel.fromEntity(tFormula);
        final entity = model.toEntity();

        expect(entity.id, tFormula.id);
        expect(entity.title, tFormula.title);
        expect(entity.inputs.first.variableName, tFormula.inputs.first.variableName);
        expect(entity.constants.first.variableName, tFormula.constants.first.variableName);
        expect(entity.outputs.first.name, tFormula.outputs.first.name);
      });
    });
  });
}
