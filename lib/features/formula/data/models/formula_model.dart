import 'dart:convert';
import 'package:objectbox/objectbox.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/formula.dart';

@Entity()
class FormulaModel {
  @Id()
  int obxId;

  @Unique()
  String id;

  String title;
  String description;
  String emoji;

  @Property(type: PropertyType.date)
  DateTime createdAt;

  @Property(type: PropertyType.date)
  DateTime lastModified;

  bool isFavorite;

  String inputsJson;
  String constantsJson;
  String outputsJson;

  FormulaModel({
    this.obxId = 0,
    required this.id,
    required this.title,
    required this.description,
    required this.emoji,
    required this.createdAt,
    required this.lastModified,
    required this.isFavorite,
    required this.inputsJson,
    required this.constantsJson,
    required this.outputsJson,
  });

  factory FormulaModel.fromEntity(Formula formula) {
    return FormulaModel(
      obxId: 0,
      id: formula.id,
      title: formula.title,
      description: formula.description,
      emoji: formula.emoji,
      createdAt: formula.createdAt,
      lastModified: formula.lastModified,
      isFavorite: formula.isFavorite,
      inputsJson: jsonEncode(formula.inputs.map((e) => {
        'variableName': e.variableName,
        'displayName': e.displayName,
        'defaultValue': e.defaultValue,
        'unit': e.unit,
      }).toList()),
      constantsJson: jsonEncode(formula.constants.map((e) => {
        'variableName': e.variableName,
        'displayName': e.displayName,
        'value': e.value,
        'unit': e.unit,
      }).toList()),
      outputsJson: jsonEncode(formula.outputs.map((e) => {
        'name': e.name,
        'expression': e.expression,
        'unit': e.unit,
      }).toList()),
    );
  }

  Formula toEntity() {
    return Formula(
      id: id,
      title: title,
      description: description,
      emoji: emoji,
      createdAt: createdAt,
      lastModified: lastModified,
      isFavorite: isFavorite,
      inputs: (jsonDecode(inputsJson) as List).map((e) {
        final map = e as Map<String, dynamic>;
        return InputParameter(
          variableName: map['variableName'] ?? '',
          displayName: map['displayName'] ?? '',
          defaultValue: (map['defaultValue'] as num?)?.toDouble() ?? 0.0,
          unit: map['unit'] ?? '',
        );
      }).toList(),
      constants: (jsonDecode(constantsJson) as List).map((e) {
        final map = e as Map<String, dynamic>;
        return ConstantParameter(
          variableName: map['variableName'] ?? '',
          displayName: map['displayName'] ?? '',
          value: (map['value'] as num?)?.toDouble() ?? 0.0,
          unit: map['unit'] ?? '',
        );
      }).toList(),
      outputs: (jsonDecode(outputsJson) as List).map((e) {
        final map = e as Map<String, dynamic>;
        return OutputParameter(
          name: map['name'] ?? '',
          expression: map['expression'] ?? '',
          unit: map['unit'] ?? '',
        );
      }).toList(),
    );
  }
}
