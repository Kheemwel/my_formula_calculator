import 'package:flutter_test/flutter_test.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/formula.dart';

void main() {
  final tDateTime = DateTime.utc(2024, 1, 1);

  final tFormula = Formula(
    id: '1',
    title: 'Test Formula',
    description: 'Test Description',
    emoji: '🧪',
    createdAt: tDateTime,
    lastModified: tDateTime,
    isFavorite: true,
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
        value: 3.14159,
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

  final tJson = {
    'id': '1',
    'title': 'Test Formula',
    'description': 'Test Description',
    'emoji': '🧪',
    'createdAt': tDateTime.toIso8601String(),
    'lastModified': tDateTime.toIso8601String(),
    'isFavorite': true,
    'inputs': [
      {'variableName': 'x', 'displayName': 'X', 'defaultValue': 1.0, 'unit': 'm'},
    ],
    'constants': [
      {'variableName': 'pi', 'displayName': 'Pi', 'value': 3.14159, 'unit': ''},
    ],
    'outputs': [
      {'name': 'Result', 'expression': 'x * pi', 'unit': 'm'},
    ],
  };

  group('Formula Entity Serialization', () {
    test('should return a valid JSON map from toJson()', () {
      final result = tFormula.toJson();
      expect(result, tJson);
    });

    test('should return a valid Formula entity from fromJson()', () {
      final result = Formula.fromJson(tJson);
      expect(result, tFormula);
    });

    test('should preserve all fields through a JSON round-trip', () {
      final json = tFormula.toJson();
      final result = Formula.fromJson(json);
      expect(result, tFormula);
      expect(result.inputs.first.variableName, 'x');
      expect(result.constants.first.value, 3.14159);
    });

    test('should support copyWith for cloning and modifications', () {
      final modified = tFormula.copyWith(title: 'New Title', isFavorite: false);
      
      expect(modified.title, 'New Title');
      expect(modified.isFavorite, false);
      expect(modified.id, tFormula.id); // preserved
      expect(modified.inputs, tFormula.inputs); // preserved
    });
  });
}
