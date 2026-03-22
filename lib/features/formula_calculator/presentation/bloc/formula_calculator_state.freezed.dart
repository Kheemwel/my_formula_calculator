// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'formula_calculator_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FormulaCalculatorState {

 Formula get formula; Map<String, double> get inputValues; Map<String, double> get results; bool get isPreview; bool get isSaving; bool get saveCompleted; String? get errorMessage;
/// Create a copy of FormulaCalculatorState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FormulaCalculatorStateCopyWith<FormulaCalculatorState> get copyWith => _$FormulaCalculatorStateCopyWithImpl<FormulaCalculatorState>(this as FormulaCalculatorState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FormulaCalculatorState&&(identical(other.formula, formula) || other.formula == formula)&&const DeepCollectionEquality().equals(other.inputValues, inputValues)&&const DeepCollectionEquality().equals(other.results, results)&&(identical(other.isPreview, isPreview) || other.isPreview == isPreview)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.saveCompleted, saveCompleted) || other.saveCompleted == saveCompleted)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,formula,const DeepCollectionEquality().hash(inputValues),const DeepCollectionEquality().hash(results),isPreview,isSaving,saveCompleted,errorMessage);

@override
String toString() {
  return 'FormulaCalculatorState(formula: $formula, inputValues: $inputValues, results: $results, isPreview: $isPreview, isSaving: $isSaving, saveCompleted: $saveCompleted, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $FormulaCalculatorStateCopyWith<$Res>  {
  factory $FormulaCalculatorStateCopyWith(FormulaCalculatorState value, $Res Function(FormulaCalculatorState) _then) = _$FormulaCalculatorStateCopyWithImpl;
@useResult
$Res call({
 Formula formula, Map<String, double> inputValues, Map<String, double> results, bool isPreview, bool isSaving, bool saveCompleted, String? errorMessage
});


$FormulaCopyWith<$Res> get formula;

}
/// @nodoc
class _$FormulaCalculatorStateCopyWithImpl<$Res>
    implements $FormulaCalculatorStateCopyWith<$Res> {
  _$FormulaCalculatorStateCopyWithImpl(this._self, this._then);

  final FormulaCalculatorState _self;
  final $Res Function(FormulaCalculatorState) _then;

/// Create a copy of FormulaCalculatorState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? formula = null,Object? inputValues = null,Object? results = null,Object? isPreview = null,Object? isSaving = null,Object? saveCompleted = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
formula: null == formula ? _self.formula : formula // ignore: cast_nullable_to_non_nullable
as Formula,inputValues: null == inputValues ? _self.inputValues : inputValues // ignore: cast_nullable_to_non_nullable
as Map<String, double>,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as Map<String, double>,isPreview: null == isPreview ? _self.isPreview : isPreview // ignore: cast_nullable_to_non_nullable
as bool,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,saveCompleted: null == saveCompleted ? _self.saveCompleted : saveCompleted // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of FormulaCalculatorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FormulaCopyWith<$Res> get formula {
  
  return $FormulaCopyWith<$Res>(_self.formula, (value) {
    return _then(_self.copyWith(formula: value));
  });
}
}


/// Adds pattern-matching-related methods to [FormulaCalculatorState].
extension FormulaCalculatorStatePatterns on FormulaCalculatorState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FormulaCalculatorState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FormulaCalculatorState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FormulaCalculatorState value)  $default,){
final _that = this;
switch (_that) {
case _FormulaCalculatorState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FormulaCalculatorState value)?  $default,){
final _that = this;
switch (_that) {
case _FormulaCalculatorState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Formula formula,  Map<String, double> inputValues,  Map<String, double> results,  bool isPreview,  bool isSaving,  bool saveCompleted,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FormulaCalculatorState() when $default != null:
return $default(_that.formula,_that.inputValues,_that.results,_that.isPreview,_that.isSaving,_that.saveCompleted,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Formula formula,  Map<String, double> inputValues,  Map<String, double> results,  bool isPreview,  bool isSaving,  bool saveCompleted,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _FormulaCalculatorState():
return $default(_that.formula,_that.inputValues,_that.results,_that.isPreview,_that.isSaving,_that.saveCompleted,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Formula formula,  Map<String, double> inputValues,  Map<String, double> results,  bool isPreview,  bool isSaving,  bool saveCompleted,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _FormulaCalculatorState() when $default != null:
return $default(_that.formula,_that.inputValues,_that.results,_that.isPreview,_that.isSaving,_that.saveCompleted,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _FormulaCalculatorState implements FormulaCalculatorState {
  const _FormulaCalculatorState({required this.formula, required final  Map<String, double> inputValues, required final  Map<String, double> results, this.isPreview = false, this.isSaving = false, this.saveCompleted = false, this.errorMessage}): _inputValues = inputValues,_results = results;
  

@override final  Formula formula;
 final  Map<String, double> _inputValues;
@override Map<String, double> get inputValues {
  if (_inputValues is EqualUnmodifiableMapView) return _inputValues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_inputValues);
}

 final  Map<String, double> _results;
@override Map<String, double> get results {
  if (_results is EqualUnmodifiableMapView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_results);
}

@override@JsonKey() final  bool isPreview;
@override@JsonKey() final  bool isSaving;
@override@JsonKey() final  bool saveCompleted;
@override final  String? errorMessage;

/// Create a copy of FormulaCalculatorState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FormulaCalculatorStateCopyWith<_FormulaCalculatorState> get copyWith => __$FormulaCalculatorStateCopyWithImpl<_FormulaCalculatorState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FormulaCalculatorState&&(identical(other.formula, formula) || other.formula == formula)&&const DeepCollectionEquality().equals(other._inputValues, _inputValues)&&const DeepCollectionEquality().equals(other._results, _results)&&(identical(other.isPreview, isPreview) || other.isPreview == isPreview)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.saveCompleted, saveCompleted) || other.saveCompleted == saveCompleted)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,formula,const DeepCollectionEquality().hash(_inputValues),const DeepCollectionEquality().hash(_results),isPreview,isSaving,saveCompleted,errorMessage);

@override
String toString() {
  return 'FormulaCalculatorState(formula: $formula, inputValues: $inputValues, results: $results, isPreview: $isPreview, isSaving: $isSaving, saveCompleted: $saveCompleted, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$FormulaCalculatorStateCopyWith<$Res> implements $FormulaCalculatorStateCopyWith<$Res> {
  factory _$FormulaCalculatorStateCopyWith(_FormulaCalculatorState value, $Res Function(_FormulaCalculatorState) _then) = __$FormulaCalculatorStateCopyWithImpl;
@override @useResult
$Res call({
 Formula formula, Map<String, double> inputValues, Map<String, double> results, bool isPreview, bool isSaving, bool saveCompleted, String? errorMessage
});


@override $FormulaCopyWith<$Res> get formula;

}
/// @nodoc
class __$FormulaCalculatorStateCopyWithImpl<$Res>
    implements _$FormulaCalculatorStateCopyWith<$Res> {
  __$FormulaCalculatorStateCopyWithImpl(this._self, this._then);

  final _FormulaCalculatorState _self;
  final $Res Function(_FormulaCalculatorState) _then;

/// Create a copy of FormulaCalculatorState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? formula = null,Object? inputValues = null,Object? results = null,Object? isPreview = null,Object? isSaving = null,Object? saveCompleted = null,Object? errorMessage = freezed,}) {
  return _then(_FormulaCalculatorState(
formula: null == formula ? _self.formula : formula // ignore: cast_nullable_to_non_nullable
as Formula,inputValues: null == inputValues ? _self._inputValues : inputValues // ignore: cast_nullable_to_non_nullable
as Map<String, double>,results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as Map<String, double>,isPreview: null == isPreview ? _self.isPreview : isPreview // ignore: cast_nullable_to_non_nullable
as bool,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,saveCompleted: null == saveCompleted ? _self.saveCompleted : saveCompleted // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of FormulaCalculatorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FormulaCopyWith<$Res> get formula {
  
  return $FormulaCopyWith<$Res>(_self.formula, (value) {
    return _then(_self.copyWith(formula: value));
  });
}
}

// dart format on
