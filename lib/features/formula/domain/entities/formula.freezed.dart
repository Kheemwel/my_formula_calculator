// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'formula.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Formula {

 String get id; String get title; String get description; String get emoji; DateTime get createdAt; DateTime get lastModified; bool get isFavorite; List<InputParameter> get inputs; List<ConstantParameter> get constants; List<OutputParameter> get outputs;
/// Create a copy of Formula
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FormulaCopyWith<Formula> get copyWith => _$FormulaCopyWithImpl<Formula>(this as Formula, _$identity);

  /// Serializes this Formula to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Formula&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.emoji, emoji) || other.emoji == emoji)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.lastModified, lastModified) || other.lastModified == lastModified)&&(identical(other.isFavorite, isFavorite) || other.isFavorite == isFavorite)&&const DeepCollectionEquality().equals(other.inputs, inputs)&&const DeepCollectionEquality().equals(other.constants, constants)&&const DeepCollectionEquality().equals(other.outputs, outputs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,emoji,createdAt,lastModified,isFavorite,const DeepCollectionEquality().hash(inputs),const DeepCollectionEquality().hash(constants),const DeepCollectionEquality().hash(outputs));

@override
String toString() {
  return 'Formula(id: $id, title: $title, description: $description, emoji: $emoji, createdAt: $createdAt, lastModified: $lastModified, isFavorite: $isFavorite, inputs: $inputs, constants: $constants, outputs: $outputs)';
}


}

/// @nodoc
abstract mixin class $FormulaCopyWith<$Res>  {
  factory $FormulaCopyWith(Formula value, $Res Function(Formula) _then) = _$FormulaCopyWithImpl;
@useResult
$Res call({
 String id, String title, String description, String emoji, DateTime createdAt, DateTime lastModified, bool isFavorite, List<InputParameter> inputs, List<ConstantParameter> constants, List<OutputParameter> outputs
});




}
/// @nodoc
class _$FormulaCopyWithImpl<$Res>
    implements $FormulaCopyWith<$Res> {
  _$FormulaCopyWithImpl(this._self, this._then);

  final Formula _self;
  final $Res Function(Formula) _then;

/// Create a copy of Formula
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = null,Object? emoji = null,Object? createdAt = null,Object? lastModified = null,Object? isFavorite = null,Object? inputs = null,Object? constants = null,Object? outputs = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,emoji: null == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastModified: null == lastModified ? _self.lastModified : lastModified // ignore: cast_nullable_to_non_nullable
as DateTime,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,inputs: null == inputs ? _self.inputs : inputs // ignore: cast_nullable_to_non_nullable
as List<InputParameter>,constants: null == constants ? _self.constants : constants // ignore: cast_nullable_to_non_nullable
as List<ConstantParameter>,outputs: null == outputs ? _self.outputs : outputs // ignore: cast_nullable_to_non_nullable
as List<OutputParameter>,
  ));
}

}


/// Adds pattern-matching-related methods to [Formula].
extension FormulaPatterns on Formula {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Formula value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Formula() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Formula value)  $default,){
final _that = this;
switch (_that) {
case _Formula():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Formula value)?  $default,){
final _that = this;
switch (_that) {
case _Formula() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String description,  String emoji,  DateTime createdAt,  DateTime lastModified,  bool isFavorite,  List<InputParameter> inputs,  List<ConstantParameter> constants,  List<OutputParameter> outputs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Formula() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.emoji,_that.createdAt,_that.lastModified,_that.isFavorite,_that.inputs,_that.constants,_that.outputs);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String description,  String emoji,  DateTime createdAt,  DateTime lastModified,  bool isFavorite,  List<InputParameter> inputs,  List<ConstantParameter> constants,  List<OutputParameter> outputs)  $default,) {final _that = this;
switch (_that) {
case _Formula():
return $default(_that.id,_that.title,_that.description,_that.emoji,_that.createdAt,_that.lastModified,_that.isFavorite,_that.inputs,_that.constants,_that.outputs);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String description,  String emoji,  DateTime createdAt,  DateTime lastModified,  bool isFavorite,  List<InputParameter> inputs,  List<ConstantParameter> constants,  List<OutputParameter> outputs)?  $default,) {final _that = this;
switch (_that) {
case _Formula() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.emoji,_that.createdAt,_that.lastModified,_that.isFavorite,_that.inputs,_that.constants,_that.outputs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Formula implements Formula {
  const _Formula({required this.id, required this.title, this.description = '', required this.emoji, required this.createdAt, required this.lastModified, this.isFavorite = false, final  List<InputParameter> inputs = const [], final  List<ConstantParameter> constants = const [], final  List<OutputParameter> outputs = const []}): _inputs = inputs,_constants = constants,_outputs = outputs;
  factory _Formula.fromJson(Map<String, dynamic> json) => _$FormulaFromJson(json);

@override final  String id;
@override final  String title;
@override@JsonKey() final  String description;
@override final  String emoji;
@override final  DateTime createdAt;
@override final  DateTime lastModified;
@override@JsonKey() final  bool isFavorite;
 final  List<InputParameter> _inputs;
@override@JsonKey() List<InputParameter> get inputs {
  if (_inputs is EqualUnmodifiableListView) return _inputs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_inputs);
}

 final  List<ConstantParameter> _constants;
@override@JsonKey() List<ConstantParameter> get constants {
  if (_constants is EqualUnmodifiableListView) return _constants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_constants);
}

 final  List<OutputParameter> _outputs;
@override@JsonKey() List<OutputParameter> get outputs {
  if (_outputs is EqualUnmodifiableListView) return _outputs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_outputs);
}


/// Create a copy of Formula
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FormulaCopyWith<_Formula> get copyWith => __$FormulaCopyWithImpl<_Formula>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FormulaToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Formula&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.emoji, emoji) || other.emoji == emoji)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.lastModified, lastModified) || other.lastModified == lastModified)&&(identical(other.isFavorite, isFavorite) || other.isFavorite == isFavorite)&&const DeepCollectionEquality().equals(other._inputs, _inputs)&&const DeepCollectionEquality().equals(other._constants, _constants)&&const DeepCollectionEquality().equals(other._outputs, _outputs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,emoji,createdAt,lastModified,isFavorite,const DeepCollectionEquality().hash(_inputs),const DeepCollectionEquality().hash(_constants),const DeepCollectionEquality().hash(_outputs));

@override
String toString() {
  return 'Formula(id: $id, title: $title, description: $description, emoji: $emoji, createdAt: $createdAt, lastModified: $lastModified, isFavorite: $isFavorite, inputs: $inputs, constants: $constants, outputs: $outputs)';
}


}

/// @nodoc
abstract mixin class _$FormulaCopyWith<$Res> implements $FormulaCopyWith<$Res> {
  factory _$FormulaCopyWith(_Formula value, $Res Function(_Formula) _then) = __$FormulaCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String description, String emoji, DateTime createdAt, DateTime lastModified, bool isFavorite, List<InputParameter> inputs, List<ConstantParameter> constants, List<OutputParameter> outputs
});




}
/// @nodoc
class __$FormulaCopyWithImpl<$Res>
    implements _$FormulaCopyWith<$Res> {
  __$FormulaCopyWithImpl(this._self, this._then);

  final _Formula _self;
  final $Res Function(_Formula) _then;

/// Create a copy of Formula
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = null,Object? emoji = null,Object? createdAt = null,Object? lastModified = null,Object? isFavorite = null,Object? inputs = null,Object? constants = null,Object? outputs = null,}) {
  return _then(_Formula(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,emoji: null == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastModified: null == lastModified ? _self.lastModified : lastModified // ignore: cast_nullable_to_non_nullable
as DateTime,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,inputs: null == inputs ? _self._inputs : inputs // ignore: cast_nullable_to_non_nullable
as List<InputParameter>,constants: null == constants ? _self._constants : constants // ignore: cast_nullable_to_non_nullable
as List<ConstantParameter>,outputs: null == outputs ? _self._outputs : outputs // ignore: cast_nullable_to_non_nullable
as List<OutputParameter>,
  ));
}


}


/// @nodoc
mixin _$InputParameter {

 String get variableName; String get displayName; double get defaultValue; String get unit;
/// Create a copy of InputParameter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InputParameterCopyWith<InputParameter> get copyWith => _$InputParameterCopyWithImpl<InputParameter>(this as InputParameter, _$identity);

  /// Serializes this InputParameter to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InputParameter&&(identical(other.variableName, variableName) || other.variableName == variableName)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.defaultValue, defaultValue) || other.defaultValue == defaultValue)&&(identical(other.unit, unit) || other.unit == unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,variableName,displayName,defaultValue,unit);

@override
String toString() {
  return 'InputParameter(variableName: $variableName, displayName: $displayName, defaultValue: $defaultValue, unit: $unit)';
}


}

/// @nodoc
abstract mixin class $InputParameterCopyWith<$Res>  {
  factory $InputParameterCopyWith(InputParameter value, $Res Function(InputParameter) _then) = _$InputParameterCopyWithImpl;
@useResult
$Res call({
 String variableName, String displayName, double defaultValue, String unit
});




}
/// @nodoc
class _$InputParameterCopyWithImpl<$Res>
    implements $InputParameterCopyWith<$Res> {
  _$InputParameterCopyWithImpl(this._self, this._then);

  final InputParameter _self;
  final $Res Function(InputParameter) _then;

/// Create a copy of InputParameter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? variableName = null,Object? displayName = null,Object? defaultValue = null,Object? unit = null,}) {
  return _then(_self.copyWith(
variableName: null == variableName ? _self.variableName : variableName // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,defaultValue: null == defaultValue ? _self.defaultValue : defaultValue // ignore: cast_nullable_to_non_nullable
as double,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [InputParameter].
extension InputParameterPatterns on InputParameter {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InputParameter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InputParameter() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InputParameter value)  $default,){
final _that = this;
switch (_that) {
case _InputParameter():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InputParameter value)?  $default,){
final _that = this;
switch (_that) {
case _InputParameter() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String variableName,  String displayName,  double defaultValue,  String unit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InputParameter() when $default != null:
return $default(_that.variableName,_that.displayName,_that.defaultValue,_that.unit);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String variableName,  String displayName,  double defaultValue,  String unit)  $default,) {final _that = this;
switch (_that) {
case _InputParameter():
return $default(_that.variableName,_that.displayName,_that.defaultValue,_that.unit);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String variableName,  String displayName,  double defaultValue,  String unit)?  $default,) {final _that = this;
switch (_that) {
case _InputParameter() when $default != null:
return $default(_that.variableName,_that.displayName,_that.defaultValue,_that.unit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InputParameter implements InputParameter {
  const _InputParameter({required this.variableName, required this.displayName, this.defaultValue = 0.0, this.unit = ''});
  factory _InputParameter.fromJson(Map<String, dynamic> json) => _$InputParameterFromJson(json);

@override final  String variableName;
@override final  String displayName;
@override@JsonKey() final  double defaultValue;
@override@JsonKey() final  String unit;

/// Create a copy of InputParameter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InputParameterCopyWith<_InputParameter> get copyWith => __$InputParameterCopyWithImpl<_InputParameter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InputParameterToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InputParameter&&(identical(other.variableName, variableName) || other.variableName == variableName)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.defaultValue, defaultValue) || other.defaultValue == defaultValue)&&(identical(other.unit, unit) || other.unit == unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,variableName,displayName,defaultValue,unit);

@override
String toString() {
  return 'InputParameter(variableName: $variableName, displayName: $displayName, defaultValue: $defaultValue, unit: $unit)';
}


}

/// @nodoc
abstract mixin class _$InputParameterCopyWith<$Res> implements $InputParameterCopyWith<$Res> {
  factory _$InputParameterCopyWith(_InputParameter value, $Res Function(_InputParameter) _then) = __$InputParameterCopyWithImpl;
@override @useResult
$Res call({
 String variableName, String displayName, double defaultValue, String unit
});




}
/// @nodoc
class __$InputParameterCopyWithImpl<$Res>
    implements _$InputParameterCopyWith<$Res> {
  __$InputParameterCopyWithImpl(this._self, this._then);

  final _InputParameter _self;
  final $Res Function(_InputParameter) _then;

/// Create a copy of InputParameter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? variableName = null,Object? displayName = null,Object? defaultValue = null,Object? unit = null,}) {
  return _then(_InputParameter(
variableName: null == variableName ? _self.variableName : variableName // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,defaultValue: null == defaultValue ? _self.defaultValue : defaultValue // ignore: cast_nullable_to_non_nullable
as double,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ConstantParameter {

 String get variableName; String get displayName; double get value; String get unit;
/// Create a copy of ConstantParameter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConstantParameterCopyWith<ConstantParameter> get copyWith => _$ConstantParameterCopyWithImpl<ConstantParameter>(this as ConstantParameter, _$identity);

  /// Serializes this ConstantParameter to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConstantParameter&&(identical(other.variableName, variableName) || other.variableName == variableName)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.value, value) || other.value == value)&&(identical(other.unit, unit) || other.unit == unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,variableName,displayName,value,unit);

@override
String toString() {
  return 'ConstantParameter(variableName: $variableName, displayName: $displayName, value: $value, unit: $unit)';
}


}

/// @nodoc
abstract mixin class $ConstantParameterCopyWith<$Res>  {
  factory $ConstantParameterCopyWith(ConstantParameter value, $Res Function(ConstantParameter) _then) = _$ConstantParameterCopyWithImpl;
@useResult
$Res call({
 String variableName, String displayName, double value, String unit
});




}
/// @nodoc
class _$ConstantParameterCopyWithImpl<$Res>
    implements $ConstantParameterCopyWith<$Res> {
  _$ConstantParameterCopyWithImpl(this._self, this._then);

  final ConstantParameter _self;
  final $Res Function(ConstantParameter) _then;

/// Create a copy of ConstantParameter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? variableName = null,Object? displayName = null,Object? value = null,Object? unit = null,}) {
  return _then(_self.copyWith(
variableName: null == variableName ? _self.variableName : variableName // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ConstantParameter].
extension ConstantParameterPatterns on ConstantParameter {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConstantParameter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConstantParameter() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConstantParameter value)  $default,){
final _that = this;
switch (_that) {
case _ConstantParameter():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConstantParameter value)?  $default,){
final _that = this;
switch (_that) {
case _ConstantParameter() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String variableName,  String displayName,  double value,  String unit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConstantParameter() when $default != null:
return $default(_that.variableName,_that.displayName,_that.value,_that.unit);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String variableName,  String displayName,  double value,  String unit)  $default,) {final _that = this;
switch (_that) {
case _ConstantParameter():
return $default(_that.variableName,_that.displayName,_that.value,_that.unit);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String variableName,  String displayName,  double value,  String unit)?  $default,) {final _that = this;
switch (_that) {
case _ConstantParameter() when $default != null:
return $default(_that.variableName,_that.displayName,_that.value,_that.unit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConstantParameter implements ConstantParameter {
  const _ConstantParameter({required this.variableName, this.displayName = '', required this.value, this.unit = ''});
  factory _ConstantParameter.fromJson(Map<String, dynamic> json) => _$ConstantParameterFromJson(json);

@override final  String variableName;
@override@JsonKey() final  String displayName;
@override final  double value;
@override@JsonKey() final  String unit;

/// Create a copy of ConstantParameter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConstantParameterCopyWith<_ConstantParameter> get copyWith => __$ConstantParameterCopyWithImpl<_ConstantParameter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConstantParameterToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConstantParameter&&(identical(other.variableName, variableName) || other.variableName == variableName)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.value, value) || other.value == value)&&(identical(other.unit, unit) || other.unit == unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,variableName,displayName,value,unit);

@override
String toString() {
  return 'ConstantParameter(variableName: $variableName, displayName: $displayName, value: $value, unit: $unit)';
}


}

/// @nodoc
abstract mixin class _$ConstantParameterCopyWith<$Res> implements $ConstantParameterCopyWith<$Res> {
  factory _$ConstantParameterCopyWith(_ConstantParameter value, $Res Function(_ConstantParameter) _then) = __$ConstantParameterCopyWithImpl;
@override @useResult
$Res call({
 String variableName, String displayName, double value, String unit
});




}
/// @nodoc
class __$ConstantParameterCopyWithImpl<$Res>
    implements _$ConstantParameterCopyWith<$Res> {
  __$ConstantParameterCopyWithImpl(this._self, this._then);

  final _ConstantParameter _self;
  final $Res Function(_ConstantParameter) _then;

/// Create a copy of ConstantParameter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? variableName = null,Object? displayName = null,Object? value = null,Object? unit = null,}) {
  return _then(_ConstantParameter(
variableName: null == variableName ? _self.variableName : variableName // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$OutputParameter {

 String get name; String get expression; String get unit;
/// Create a copy of OutputParameter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OutputParameterCopyWith<OutputParameter> get copyWith => _$OutputParameterCopyWithImpl<OutputParameter>(this as OutputParameter, _$identity);

  /// Serializes this OutputParameter to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OutputParameter&&(identical(other.name, name) || other.name == name)&&(identical(other.expression, expression) || other.expression == expression)&&(identical(other.unit, unit) || other.unit == unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,expression,unit);

@override
String toString() {
  return 'OutputParameter(name: $name, expression: $expression, unit: $unit)';
}


}

/// @nodoc
abstract mixin class $OutputParameterCopyWith<$Res>  {
  factory $OutputParameterCopyWith(OutputParameter value, $Res Function(OutputParameter) _then) = _$OutputParameterCopyWithImpl;
@useResult
$Res call({
 String name, String expression, String unit
});




}
/// @nodoc
class _$OutputParameterCopyWithImpl<$Res>
    implements $OutputParameterCopyWith<$Res> {
  _$OutputParameterCopyWithImpl(this._self, this._then);

  final OutputParameter _self;
  final $Res Function(OutputParameter) _then;

/// Create a copy of OutputParameter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? expression = null,Object? unit = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,expression: null == expression ? _self.expression : expression // ignore: cast_nullable_to_non_nullable
as String,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [OutputParameter].
extension OutputParameterPatterns on OutputParameter {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OutputParameter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OutputParameter() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OutputParameter value)  $default,){
final _that = this;
switch (_that) {
case _OutputParameter():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OutputParameter value)?  $default,){
final _that = this;
switch (_that) {
case _OutputParameter() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String expression,  String unit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OutputParameter() when $default != null:
return $default(_that.name,_that.expression,_that.unit);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String expression,  String unit)  $default,) {final _that = this;
switch (_that) {
case _OutputParameter():
return $default(_that.name,_that.expression,_that.unit);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String expression,  String unit)?  $default,) {final _that = this;
switch (_that) {
case _OutputParameter() when $default != null:
return $default(_that.name,_that.expression,_that.unit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OutputParameter implements OutputParameter {
  const _OutputParameter({required this.name, required this.expression, this.unit = ''});
  factory _OutputParameter.fromJson(Map<String, dynamic> json) => _$OutputParameterFromJson(json);

@override final  String name;
@override final  String expression;
@override@JsonKey() final  String unit;

/// Create a copy of OutputParameter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OutputParameterCopyWith<_OutputParameter> get copyWith => __$OutputParameterCopyWithImpl<_OutputParameter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OutputParameterToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OutputParameter&&(identical(other.name, name) || other.name == name)&&(identical(other.expression, expression) || other.expression == expression)&&(identical(other.unit, unit) || other.unit == unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,expression,unit);

@override
String toString() {
  return 'OutputParameter(name: $name, expression: $expression, unit: $unit)';
}


}

/// @nodoc
abstract mixin class _$OutputParameterCopyWith<$Res> implements $OutputParameterCopyWith<$Res> {
  factory _$OutputParameterCopyWith(_OutputParameter value, $Res Function(_OutputParameter) _then) = __$OutputParameterCopyWithImpl;
@override @useResult
$Res call({
 String name, String expression, String unit
});




}
/// @nodoc
class __$OutputParameterCopyWithImpl<$Res>
    implements _$OutputParameterCopyWith<$Res> {
  __$OutputParameterCopyWithImpl(this._self, this._then);

  final _OutputParameter _self;
  final $Res Function(_OutputParameter) _then;

/// Create a copy of OutputParameter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? expression = null,Object? unit = null,}) {
  return _then(_OutputParameter(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,expression: null == expression ? _self.expression : expression // ignore: cast_nullable_to_non_nullable
as String,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
