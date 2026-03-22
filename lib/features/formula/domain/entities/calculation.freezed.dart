// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'calculation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Calculation {

 String get id; String get formulaId; String get formulaTitle; DateTime get timestamp; List<CalculationInput> get inputs; List<CalculationResult> get results;
/// Create a copy of Calculation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalculationCopyWith<Calculation> get copyWith => _$CalculationCopyWithImpl<Calculation>(this as Calculation, _$identity);

  /// Serializes this Calculation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Calculation&&(identical(other.id, id) || other.id == id)&&(identical(other.formulaId, formulaId) || other.formulaId == formulaId)&&(identical(other.formulaTitle, formulaTitle) || other.formulaTitle == formulaTitle)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&const DeepCollectionEquality().equals(other.inputs, inputs)&&const DeepCollectionEquality().equals(other.results, results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,formulaId,formulaTitle,timestamp,const DeepCollectionEquality().hash(inputs),const DeepCollectionEquality().hash(results));

@override
String toString() {
  return 'Calculation(id: $id, formulaId: $formulaId, formulaTitle: $formulaTitle, timestamp: $timestamp, inputs: $inputs, results: $results)';
}


}

/// @nodoc
abstract mixin class $CalculationCopyWith<$Res>  {
  factory $CalculationCopyWith(Calculation value, $Res Function(Calculation) _then) = _$CalculationCopyWithImpl;
@useResult
$Res call({
 String id, String formulaId, String formulaTitle, DateTime timestamp, List<CalculationInput> inputs, List<CalculationResult> results
});




}
/// @nodoc
class _$CalculationCopyWithImpl<$Res>
    implements $CalculationCopyWith<$Res> {
  _$CalculationCopyWithImpl(this._self, this._then);

  final Calculation _self;
  final $Res Function(Calculation) _then;

/// Create a copy of Calculation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? formulaId = null,Object? formulaTitle = null,Object? timestamp = null,Object? inputs = null,Object? results = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,formulaId: null == formulaId ? _self.formulaId : formulaId // ignore: cast_nullable_to_non_nullable
as String,formulaTitle: null == formulaTitle ? _self.formulaTitle : formulaTitle // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,inputs: null == inputs ? _self.inputs : inputs // ignore: cast_nullable_to_non_nullable
as List<CalculationInput>,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<CalculationResult>,
  ));
}

}


/// Adds pattern-matching-related methods to [Calculation].
extension CalculationPatterns on Calculation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Calculation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Calculation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Calculation value)  $default,){
final _that = this;
switch (_that) {
case _Calculation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Calculation value)?  $default,){
final _that = this;
switch (_that) {
case _Calculation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String formulaId,  String formulaTitle,  DateTime timestamp,  List<CalculationInput> inputs,  List<CalculationResult> results)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Calculation() when $default != null:
return $default(_that.id,_that.formulaId,_that.formulaTitle,_that.timestamp,_that.inputs,_that.results);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String formulaId,  String formulaTitle,  DateTime timestamp,  List<CalculationInput> inputs,  List<CalculationResult> results)  $default,) {final _that = this;
switch (_that) {
case _Calculation():
return $default(_that.id,_that.formulaId,_that.formulaTitle,_that.timestamp,_that.inputs,_that.results);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String formulaId,  String formulaTitle,  DateTime timestamp,  List<CalculationInput> inputs,  List<CalculationResult> results)?  $default,) {final _that = this;
switch (_that) {
case _Calculation() when $default != null:
return $default(_that.id,_that.formulaId,_that.formulaTitle,_that.timestamp,_that.inputs,_that.results);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Calculation implements Calculation {
  const _Calculation({required this.id, required this.formulaId, required this.formulaTitle, required this.timestamp, required final  List<CalculationInput> inputs, required final  List<CalculationResult> results}): _inputs = inputs,_results = results;
  factory _Calculation.fromJson(Map<String, dynamic> json) => _$CalculationFromJson(json);

@override final  String id;
@override final  String formulaId;
@override final  String formulaTitle;
@override final  DateTime timestamp;
 final  List<CalculationInput> _inputs;
@override List<CalculationInput> get inputs {
  if (_inputs is EqualUnmodifiableListView) return _inputs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_inputs);
}

 final  List<CalculationResult> _results;
@override List<CalculationResult> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}


/// Create a copy of Calculation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalculationCopyWith<_Calculation> get copyWith => __$CalculationCopyWithImpl<_Calculation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CalculationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Calculation&&(identical(other.id, id) || other.id == id)&&(identical(other.formulaId, formulaId) || other.formulaId == formulaId)&&(identical(other.formulaTitle, formulaTitle) || other.formulaTitle == formulaTitle)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&const DeepCollectionEquality().equals(other._inputs, _inputs)&&const DeepCollectionEquality().equals(other._results, _results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,formulaId,formulaTitle,timestamp,const DeepCollectionEquality().hash(_inputs),const DeepCollectionEquality().hash(_results));

@override
String toString() {
  return 'Calculation(id: $id, formulaId: $formulaId, formulaTitle: $formulaTitle, timestamp: $timestamp, inputs: $inputs, results: $results)';
}


}

/// @nodoc
abstract mixin class _$CalculationCopyWith<$Res> implements $CalculationCopyWith<$Res> {
  factory _$CalculationCopyWith(_Calculation value, $Res Function(_Calculation) _then) = __$CalculationCopyWithImpl;
@override @useResult
$Res call({
 String id, String formulaId, String formulaTitle, DateTime timestamp, List<CalculationInput> inputs, List<CalculationResult> results
});




}
/// @nodoc
class __$CalculationCopyWithImpl<$Res>
    implements _$CalculationCopyWith<$Res> {
  __$CalculationCopyWithImpl(this._self, this._then);

  final _Calculation _self;
  final $Res Function(_Calculation) _then;

/// Create a copy of Calculation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? formulaId = null,Object? formulaTitle = null,Object? timestamp = null,Object? inputs = null,Object? results = null,}) {
  return _then(_Calculation(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,formulaId: null == formulaId ? _self.formulaId : formulaId // ignore: cast_nullable_to_non_nullable
as String,formulaTitle: null == formulaTitle ? _self.formulaTitle : formulaTitle // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,inputs: null == inputs ? _self._inputs : inputs // ignore: cast_nullable_to_non_nullable
as List<CalculationInput>,results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<CalculationResult>,
  ));
}


}


/// @nodoc
mixin _$CalculationInput {

 String get name; double get value; String get unit;
/// Create a copy of CalculationInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalculationInputCopyWith<CalculationInput> get copyWith => _$CalculationInputCopyWithImpl<CalculationInput>(this as CalculationInput, _$identity);

  /// Serializes this CalculationInput to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalculationInput&&(identical(other.name, name) || other.name == name)&&(identical(other.value, value) || other.value == value)&&(identical(other.unit, unit) || other.unit == unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,value,unit);

@override
String toString() {
  return 'CalculationInput(name: $name, value: $value, unit: $unit)';
}


}

/// @nodoc
abstract mixin class $CalculationInputCopyWith<$Res>  {
  factory $CalculationInputCopyWith(CalculationInput value, $Res Function(CalculationInput) _then) = _$CalculationInputCopyWithImpl;
@useResult
$Res call({
 String name, double value, String unit
});




}
/// @nodoc
class _$CalculationInputCopyWithImpl<$Res>
    implements $CalculationInputCopyWith<$Res> {
  _$CalculationInputCopyWithImpl(this._self, this._then);

  final CalculationInput _self;
  final $Res Function(CalculationInput) _then;

/// Create a copy of CalculationInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? value = null,Object? unit = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CalculationInput].
extension CalculationInputPatterns on CalculationInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalculationInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalculationInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalculationInput value)  $default,){
final _that = this;
switch (_that) {
case _CalculationInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalculationInput value)?  $default,){
final _that = this;
switch (_that) {
case _CalculationInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  double value,  String unit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalculationInput() when $default != null:
return $default(_that.name,_that.value,_that.unit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  double value,  String unit)  $default,) {final _that = this;
switch (_that) {
case _CalculationInput():
return $default(_that.name,_that.value,_that.unit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  double value,  String unit)?  $default,) {final _that = this;
switch (_that) {
case _CalculationInput() when $default != null:
return $default(_that.name,_that.value,_that.unit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CalculationInput implements CalculationInput {
  const _CalculationInput({required this.name, required this.value, this.unit = ''});
  factory _CalculationInput.fromJson(Map<String, dynamic> json) => _$CalculationInputFromJson(json);

@override final  String name;
@override final  double value;
@override@JsonKey() final  String unit;

/// Create a copy of CalculationInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalculationInputCopyWith<_CalculationInput> get copyWith => __$CalculationInputCopyWithImpl<_CalculationInput>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CalculationInputToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalculationInput&&(identical(other.name, name) || other.name == name)&&(identical(other.value, value) || other.value == value)&&(identical(other.unit, unit) || other.unit == unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,value,unit);

@override
String toString() {
  return 'CalculationInput(name: $name, value: $value, unit: $unit)';
}


}

/// @nodoc
abstract mixin class _$CalculationInputCopyWith<$Res> implements $CalculationInputCopyWith<$Res> {
  factory _$CalculationInputCopyWith(_CalculationInput value, $Res Function(_CalculationInput) _then) = __$CalculationInputCopyWithImpl;
@override @useResult
$Res call({
 String name, double value, String unit
});




}
/// @nodoc
class __$CalculationInputCopyWithImpl<$Res>
    implements _$CalculationInputCopyWith<$Res> {
  __$CalculationInputCopyWithImpl(this._self, this._then);

  final _CalculationInput _self;
  final $Res Function(_CalculationInput) _then;

/// Create a copy of CalculationInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? value = null,Object? unit = null,}) {
  return _then(_CalculationInput(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$CalculationResult {

 String get name; String get expression; double get value; String get unit;
/// Create a copy of CalculationResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalculationResultCopyWith<CalculationResult> get copyWith => _$CalculationResultCopyWithImpl<CalculationResult>(this as CalculationResult, _$identity);

  /// Serializes this CalculationResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalculationResult&&(identical(other.name, name) || other.name == name)&&(identical(other.expression, expression) || other.expression == expression)&&(identical(other.value, value) || other.value == value)&&(identical(other.unit, unit) || other.unit == unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,expression,value,unit);

@override
String toString() {
  return 'CalculationResult(name: $name, expression: $expression, value: $value, unit: $unit)';
}


}

/// @nodoc
abstract mixin class $CalculationResultCopyWith<$Res>  {
  factory $CalculationResultCopyWith(CalculationResult value, $Res Function(CalculationResult) _then) = _$CalculationResultCopyWithImpl;
@useResult
$Res call({
 String name, String expression, double value, String unit
});




}
/// @nodoc
class _$CalculationResultCopyWithImpl<$Res>
    implements $CalculationResultCopyWith<$Res> {
  _$CalculationResultCopyWithImpl(this._self, this._then);

  final CalculationResult _self;
  final $Res Function(CalculationResult) _then;

/// Create a copy of CalculationResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? expression = null,Object? value = null,Object? unit = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,expression: null == expression ? _self.expression : expression // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CalculationResult].
extension CalculationResultPatterns on CalculationResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalculationResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalculationResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalculationResult value)  $default,){
final _that = this;
switch (_that) {
case _CalculationResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalculationResult value)?  $default,){
final _that = this;
switch (_that) {
case _CalculationResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String expression,  double value,  String unit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalculationResult() when $default != null:
return $default(_that.name,_that.expression,_that.value,_that.unit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String expression,  double value,  String unit)  $default,) {final _that = this;
switch (_that) {
case _CalculationResult():
return $default(_that.name,_that.expression,_that.value,_that.unit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String expression,  double value,  String unit)?  $default,) {final _that = this;
switch (_that) {
case _CalculationResult() when $default != null:
return $default(_that.name,_that.expression,_that.value,_that.unit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CalculationResult implements CalculationResult {
  const _CalculationResult({required this.name, this.expression = '', required this.value, this.unit = ''});
  factory _CalculationResult.fromJson(Map<String, dynamic> json) => _$CalculationResultFromJson(json);

@override final  String name;
@override@JsonKey() final  String expression;
@override final  double value;
@override@JsonKey() final  String unit;

/// Create a copy of CalculationResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalculationResultCopyWith<_CalculationResult> get copyWith => __$CalculationResultCopyWithImpl<_CalculationResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CalculationResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalculationResult&&(identical(other.name, name) || other.name == name)&&(identical(other.expression, expression) || other.expression == expression)&&(identical(other.value, value) || other.value == value)&&(identical(other.unit, unit) || other.unit == unit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,expression,value,unit);

@override
String toString() {
  return 'CalculationResult(name: $name, expression: $expression, value: $value, unit: $unit)';
}


}

/// @nodoc
abstract mixin class _$CalculationResultCopyWith<$Res> implements $CalculationResultCopyWith<$Res> {
  factory _$CalculationResultCopyWith(_CalculationResult value, $Res Function(_CalculationResult) _then) = __$CalculationResultCopyWithImpl;
@override @useResult
$Res call({
 String name, String expression, double value, String unit
});




}
/// @nodoc
class __$CalculationResultCopyWithImpl<$Res>
    implements _$CalculationResultCopyWith<$Res> {
  __$CalculationResultCopyWithImpl(this._self, this._then);

  final _CalculationResult _self;
  final $Res Function(_CalculationResult) _then;

/// Create a copy of CalculationResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? expression = null,Object? value = null,Object? unit = null,}) {
  return _then(_CalculationResult(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,expression: null == expression ? _self.expression : expression // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
