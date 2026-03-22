import 'package:freezed_annotation/freezed_annotation.dart';

part 'formula.freezed.dart';
part 'formula.g.dart';

@freezed
abstract class Formula with _$Formula {
  const factory Formula({
    required String id,
    required String title,
    @Default('') String description,
    required String emoji,
    required DateTime createdAt,
    required DateTime lastModified,
    @Default(false) bool isFavorite,
    @Default([]) List<InputParameter> inputs,
    @Default([]) List<ConstantParameter> constants,
    @Default([]) List<OutputParameter> outputs,
  }) = _Formula;

  factory Formula.fromJson(Map<String, dynamic> json) => _$FormulaFromJson(json);
}

@freezed
abstract class InputParameter with _$InputParameter {
  const factory InputParameter({
    required String variableName,
    required String displayName,
    @Default(0.0) double defaultValue,
    @Default('') String unit,
  }) = _InputParameter;

  factory InputParameter.fromJson(Map<String, dynamic> json) => _$InputParameterFromJson(json);
}

@freezed
abstract class ConstantParameter with _$ConstantParameter {
  const factory ConstantParameter({
    required String variableName,
    @Default('') String displayName,
    required double value,
    @Default('') String unit,
  }) = _ConstantParameter;

  factory ConstantParameter.fromJson(Map<String, dynamic> json) => _$ConstantParameterFromJson(json);
}

@freezed
abstract class OutputParameter with _$OutputParameter {
  const factory OutputParameter({
    required String name,
    required String expression,
    @Default('') String unit,
  }) = _OutputParameter;

  factory OutputParameter.fromJson(Map<String, dynamic> json) => _$OutputParameterFromJson(json);
}
