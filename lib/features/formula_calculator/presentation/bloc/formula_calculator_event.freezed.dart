// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'formula_calculator_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FormulaCalculatorEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FormulaCalculatorEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FormulaCalculatorEvent()';
}


}

/// @nodoc
class $FormulaCalculatorEventCopyWith<$Res>  {
$FormulaCalculatorEventCopyWith(FormulaCalculatorEvent _, $Res Function(FormulaCalculatorEvent) __);
}


/// Adds pattern-matching-related methods to [FormulaCalculatorEvent].
extension FormulaCalculatorEventPatterns on FormulaCalculatorEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Started value)?  started,TResult Function( InputValueChanged value)?  inputValueChanged,TResult Function( RecordRequested value)?  recordRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Started() when started != null:
return started(_that);case InputValueChanged() when inputValueChanged != null:
return inputValueChanged(_that);case RecordRequested() when recordRequested != null:
return recordRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Started value)  started,required TResult Function( InputValueChanged value)  inputValueChanged,required TResult Function( RecordRequested value)  recordRequested,}){
final _that = this;
switch (_that) {
case Started():
return started(_that);case InputValueChanged():
return inputValueChanged(_that);case RecordRequested():
return recordRequested(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Started value)?  started,TResult? Function( InputValueChanged value)?  inputValueChanged,TResult? Function( RecordRequested value)?  recordRequested,}){
final _that = this;
switch (_that) {
case Started() when started != null:
return started(_that);case InputValueChanged() when inputValueChanged != null:
return inputValueChanged(_that);case RecordRequested() when recordRequested != null:
return recordRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Formula formula,  bool isPreview)?  started,TResult Function( String variableName,  double value)?  inputValueChanged,TResult Function()?  recordRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Started() when started != null:
return started(_that.formula,_that.isPreview);case InputValueChanged() when inputValueChanged != null:
return inputValueChanged(_that.variableName,_that.value);case RecordRequested() when recordRequested != null:
return recordRequested();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Formula formula,  bool isPreview)  started,required TResult Function( String variableName,  double value)  inputValueChanged,required TResult Function()  recordRequested,}) {final _that = this;
switch (_that) {
case Started():
return started(_that.formula,_that.isPreview);case InputValueChanged():
return inputValueChanged(_that.variableName,_that.value);case RecordRequested():
return recordRequested();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Formula formula,  bool isPreview)?  started,TResult? Function( String variableName,  double value)?  inputValueChanged,TResult? Function()?  recordRequested,}) {final _that = this;
switch (_that) {
case Started() when started != null:
return started(_that.formula,_that.isPreview);case InputValueChanged() when inputValueChanged != null:
return inputValueChanged(_that.variableName,_that.value);case RecordRequested() when recordRequested != null:
return recordRequested();case _:
  return null;

}
}

}

/// @nodoc


class Started implements FormulaCalculatorEvent {
  const Started(this.formula, {this.isPreview = false});
  

 final  Formula formula;
@JsonKey() final  bool isPreview;

/// Create a copy of FormulaCalculatorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StartedCopyWith<Started> get copyWith => _$StartedCopyWithImpl<Started>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Started&&(identical(other.formula, formula) || other.formula == formula)&&(identical(other.isPreview, isPreview) || other.isPreview == isPreview));
}


@override
int get hashCode => Object.hash(runtimeType,formula,isPreview);

@override
String toString() {
  return 'FormulaCalculatorEvent.started(formula: $formula, isPreview: $isPreview)';
}


}

/// @nodoc
abstract mixin class $StartedCopyWith<$Res> implements $FormulaCalculatorEventCopyWith<$Res> {
  factory $StartedCopyWith(Started value, $Res Function(Started) _then) = _$StartedCopyWithImpl;
@useResult
$Res call({
 Formula formula, bool isPreview
});


$FormulaCopyWith<$Res> get formula;

}
/// @nodoc
class _$StartedCopyWithImpl<$Res>
    implements $StartedCopyWith<$Res> {
  _$StartedCopyWithImpl(this._self, this._then);

  final Started _self;
  final $Res Function(Started) _then;

/// Create a copy of FormulaCalculatorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? formula = null,Object? isPreview = null,}) {
  return _then(Started(
null == formula ? _self.formula : formula // ignore: cast_nullable_to_non_nullable
as Formula,isPreview: null == isPreview ? _self.isPreview : isPreview // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of FormulaCalculatorEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FormulaCopyWith<$Res> get formula {
  
  return $FormulaCopyWith<$Res>(_self.formula, (value) {
    return _then(_self.copyWith(formula: value));
  });
}
}

/// @nodoc


class InputValueChanged implements FormulaCalculatorEvent {
  const InputValueChanged(this.variableName, this.value);
  

 final  String variableName;
 final  double value;

/// Create a copy of FormulaCalculatorEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InputValueChangedCopyWith<InputValueChanged> get copyWith => _$InputValueChangedCopyWithImpl<InputValueChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InputValueChanged&&(identical(other.variableName, variableName) || other.variableName == variableName)&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,variableName,value);

@override
String toString() {
  return 'FormulaCalculatorEvent.inputValueChanged(variableName: $variableName, value: $value)';
}


}

/// @nodoc
abstract mixin class $InputValueChangedCopyWith<$Res> implements $FormulaCalculatorEventCopyWith<$Res> {
  factory $InputValueChangedCopyWith(InputValueChanged value, $Res Function(InputValueChanged) _then) = _$InputValueChangedCopyWithImpl;
@useResult
$Res call({
 String variableName, double value
});




}
/// @nodoc
class _$InputValueChangedCopyWithImpl<$Res>
    implements $InputValueChangedCopyWith<$Res> {
  _$InputValueChangedCopyWithImpl(this._self, this._then);

  final InputValueChanged _self;
  final $Res Function(InputValueChanged) _then;

/// Create a copy of FormulaCalculatorEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? variableName = null,Object? value = null,}) {
  return _then(InputValueChanged(
null == variableName ? _self.variableName : variableName // ignore: cast_nullable_to_non_nullable
as String,null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc


class RecordRequested implements FormulaCalculatorEvent {
  const RecordRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecordRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FormulaCalculatorEvent.recordRequested()';
}


}




// dart format on
