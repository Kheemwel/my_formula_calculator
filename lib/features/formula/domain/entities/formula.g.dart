// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'formula.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Formula _$FormulaFromJson(Map<String, dynamic> json) => _Formula(
  id: json['id'] as String,
  title: json['title'] as String,
  description: json['description'] as String? ?? '',
  emoji: json['emoji'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  lastModified: DateTime.parse(json['lastModified'] as String),
  isFavorite: json['isFavorite'] as bool? ?? false,
  inputs:
      (json['inputs'] as List<dynamic>?)
          ?.map((e) => InputParameter.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  constants:
      (json['constants'] as List<dynamic>?)
          ?.map((e) => ConstantParameter.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  outputs:
      (json['outputs'] as List<dynamic>?)
          ?.map((e) => OutputParameter.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$FormulaToJson(_Formula instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'emoji': instance.emoji,
  'createdAt': instance.createdAt.toIso8601String(),
  'lastModified': instance.lastModified.toIso8601String(),
  'isFavorite': instance.isFavorite,
  'inputs': instance.inputs.map((e) => e.toJson()).toList(),
  'constants': instance.constants.map((e) => e.toJson()).toList(),
  'outputs': instance.outputs.map((e) => e.toJson()).toList(),
};

_InputParameter _$InputParameterFromJson(Map<String, dynamic> json) =>
    _InputParameter(
      variableName: json['variableName'] as String,
      displayName: json['displayName'] as String,
      defaultValue: (json['defaultValue'] as num?)?.toDouble() ?? 0.0,
      unit: json['unit'] as String? ?? '',
    );

Map<String, dynamic> _$InputParameterToJson(_InputParameter instance) =>
    <String, dynamic>{
      'variableName': instance.variableName,
      'displayName': instance.displayName,
      'defaultValue': instance.defaultValue,
      'unit': instance.unit,
    };

_ConstantParameter _$ConstantParameterFromJson(Map<String, dynamic> json) =>
    _ConstantParameter(
      variableName: json['variableName'] as String,
      displayName: json['displayName'] as String? ?? '',
      value: (json['value'] as num).toDouble(),
      unit: json['unit'] as String? ?? '',
    );

Map<String, dynamic> _$ConstantParameterToJson(_ConstantParameter instance) =>
    <String, dynamic>{
      'variableName': instance.variableName,
      'displayName': instance.displayName,
      'value': instance.value,
      'unit': instance.unit,
    };

_OutputParameter _$OutputParameterFromJson(Map<String, dynamic> json) =>
    _OutputParameter(
      name: json['name'] as String,
      expression: json['expression'] as String,
      unit: json['unit'] as String? ?? '',
    );

Map<String, dynamic> _$OutputParameterToJson(_OutputParameter instance) =>
    <String, dynamic>{
      'name': instance.name,
      'expression': instance.expression,
      'unit': instance.unit,
    };
