import 'dart:convert';
import 'package:objectbox/objectbox.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/calculation.dart';

@Entity()
class CalculationModel {
  @Id()
  int obxId;

  @Unique()
  String id;

  String formulaId;
  String formulaTitle;

  @Property(type: PropertyType.date)
  DateTime timestamp;

  String inputsJson;
  String resultsJson;

  CalculationModel({
    this.obxId = 0,
    required this.id,
    required this.formulaId,
    required this.formulaTitle,
    required this.timestamp,
    required this.inputsJson,
    required this.resultsJson,
  });

  factory CalculationModel.fromEntity(Calculation entity) {
    return CalculationModel(
      obxId: 0,
      id: entity.id,
      formulaId: entity.formulaId,
      formulaTitle: entity.formulaTitle,
      timestamp: entity.timestamp,
      inputsJson: jsonEncode(entity.inputs.map((e) => {
        'name': e.name,
        'value': e.value,
        'unit': e.unit,
      }).toList()),
      resultsJson: jsonEncode(entity.results.map((e) => {
        'name': e.name,
        'expression': e.expression,
        'value': e.value,
        'unit': e.unit,
      }).toList()),
    );
  }

  Calculation toEntity() {
    return Calculation(
      id: id,
      formulaId: formulaId,
      formulaTitle: formulaTitle,
      timestamp: timestamp,
      inputs: (jsonDecode(inputsJson) as List).map((e) {
        final map = e as Map<String, dynamic>;
        return CalculationInput(
          name: map['name'] ?? '',
          value: (map['value'] as num?)?.toDouble() ?? 0.0,
          unit: map['unit'] ?? '',
        );
      }).toList(),
      results: (jsonDecode(resultsJson) as List).map((e) {
        final map = e as Map<String, dynamic>;
        return CalculationResult(
          name: map['name'] ?? '',
          expression: map['expression'] ?? '',
          value: (map['value'] as num?)?.toDouble() ?? 0.0,
          unit: map['unit'] ?? '',
        );
      }).toList(),
    );
  }
}
