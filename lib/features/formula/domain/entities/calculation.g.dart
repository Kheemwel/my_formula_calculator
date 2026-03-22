// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calculation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Calculation _$CalculationFromJson(Map<String, dynamic> json) => _Calculation(
  id: json['id'] as String,
  formulaId: json['formulaId'] as String,
  formulaTitle: json['formulaTitle'] as String,
  timestamp: DateTime.parse(json['timestamp'] as String),
  inputs: (json['inputs'] as List<dynamic>)
      .map((e) => CalculationInput.fromJson(e as Map<String, dynamic>))
      .toList(),
  results: (json['results'] as List<dynamic>)
      .map((e) => CalculationResult.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$CalculationToJson(_Calculation instance) =>
    <String, dynamic>{
      'id': instance.id,
      'formulaId': instance.formulaId,
      'formulaTitle': instance.formulaTitle,
      'timestamp': instance.timestamp.toIso8601String(),
      'inputs': instance.inputs.map((e) => e.toJson()).toList(),
      'results': instance.results.map((e) => e.toJson()).toList(),
    };

_CalculationInput _$CalculationInputFromJson(Map<String, dynamic> json) =>
    _CalculationInput(
      name: json['name'] as String,
      value: (json['value'] as num).toDouble(),
      unit: json['unit'] as String? ?? '',
    );

Map<String, dynamic> _$CalculationInputToJson(_CalculationInput instance) =>
    <String, dynamic>{
      'name': instance.name,
      'value': instance.value,
      'unit': instance.unit,
    };

_CalculationResult _$CalculationResultFromJson(Map<String, dynamic> json) =>
    _CalculationResult(
      name: json['name'] as String,
      expression: json['expression'] as String? ?? '',
      value: (json['value'] as num).toDouble(),
      unit: json['unit'] as String? ?? '',
    );

Map<String, dynamic> _$CalculationResultToJson(_CalculationResult instance) =>
    <String, dynamic>{
      'name': instance.name,
      'expression': instance.expression,
      'value': instance.value,
      'unit': instance.unit,
    };
