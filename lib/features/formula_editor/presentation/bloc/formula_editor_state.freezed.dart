// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'formula_editor_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FormulaEditorState {

 Formula get formula; bool get isSaving; bool get isNew; String? get errorMessage; bool get showFieldErrors; bool get saveSuccess;
/// Create a copy of FormulaEditorState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FormulaEditorStateCopyWith<FormulaEditorState> get copyWith => _$FormulaEditorStateCopyWithImpl<FormulaEditorState>(this as FormulaEditorState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FormulaEditorState&&(identical(other.formula, formula) || other.formula == formula)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.isNew, isNew) || other.isNew == isNew)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.showFieldErrors, showFieldErrors) || other.showFieldErrors == showFieldErrors)&&(identical(other.saveSuccess, saveSuccess) || other.saveSuccess == saveSuccess));
}


@override
int get hashCode => Object.hash(runtimeType,formula,isSaving,isNew,errorMessage,showFieldErrors,saveSuccess);

@override
String toString() {
  return 'FormulaEditorState(formula: $formula, isSaving: $isSaving, isNew: $isNew, errorMessage: $errorMessage, showFieldErrors: $showFieldErrors, saveSuccess: $saveSuccess)';
}


}

/// @nodoc
abstract mixin class $FormulaEditorStateCopyWith<$Res>  {
  factory $FormulaEditorStateCopyWith(FormulaEditorState value, $Res Function(FormulaEditorState) _then) = _$FormulaEditorStateCopyWithImpl;
@useResult
$Res call({
 Formula formula, bool isSaving, bool isNew, String? errorMessage, bool showFieldErrors, bool saveSuccess
});


$FormulaCopyWith<$Res> get formula;

}
/// @nodoc
class _$FormulaEditorStateCopyWithImpl<$Res>
    implements $FormulaEditorStateCopyWith<$Res> {
  _$FormulaEditorStateCopyWithImpl(this._self, this._then);

  final FormulaEditorState _self;
  final $Res Function(FormulaEditorState) _then;

/// Create a copy of FormulaEditorState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? formula = null,Object? isSaving = null,Object? isNew = null,Object? errorMessage = freezed,Object? showFieldErrors = null,Object? saveSuccess = null,}) {
  return _then(_self.copyWith(
formula: null == formula ? _self.formula : formula // ignore: cast_nullable_to_non_nullable
as Formula,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,isNew: null == isNew ? _self.isNew : isNew // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,showFieldErrors: null == showFieldErrors ? _self.showFieldErrors : showFieldErrors // ignore: cast_nullable_to_non_nullable
as bool,saveSuccess: null == saveSuccess ? _self.saveSuccess : saveSuccess // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of FormulaEditorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FormulaCopyWith<$Res> get formula {
  
  return $FormulaCopyWith<$Res>(_self.formula, (value) {
    return _then(_self.copyWith(formula: value));
  });
}
}


/// Adds pattern-matching-related methods to [FormulaEditorState].
extension FormulaEditorStatePatterns on FormulaEditorState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FormulaEditorState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FormulaEditorState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FormulaEditorState value)  $default,){
final _that = this;
switch (_that) {
case _FormulaEditorState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FormulaEditorState value)?  $default,){
final _that = this;
switch (_that) {
case _FormulaEditorState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Formula formula,  bool isSaving,  bool isNew,  String? errorMessage,  bool showFieldErrors,  bool saveSuccess)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FormulaEditorState() when $default != null:
return $default(_that.formula,_that.isSaving,_that.isNew,_that.errorMessage,_that.showFieldErrors,_that.saveSuccess);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Formula formula,  bool isSaving,  bool isNew,  String? errorMessage,  bool showFieldErrors,  bool saveSuccess)  $default,) {final _that = this;
switch (_that) {
case _FormulaEditorState():
return $default(_that.formula,_that.isSaving,_that.isNew,_that.errorMessage,_that.showFieldErrors,_that.saveSuccess);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Formula formula,  bool isSaving,  bool isNew,  String? errorMessage,  bool showFieldErrors,  bool saveSuccess)?  $default,) {final _that = this;
switch (_that) {
case _FormulaEditorState() when $default != null:
return $default(_that.formula,_that.isSaving,_that.isNew,_that.errorMessage,_that.showFieldErrors,_that.saveSuccess);case _:
  return null;

}
}

}

/// @nodoc


class _FormulaEditorState implements FormulaEditorState {
  const _FormulaEditorState({required this.formula, required this.isSaving, required this.isNew, this.errorMessage, required this.showFieldErrors, required this.saveSuccess});
  

@override final  Formula formula;
@override final  bool isSaving;
@override final  bool isNew;
@override final  String? errorMessage;
@override final  bool showFieldErrors;
@override final  bool saveSuccess;

/// Create a copy of FormulaEditorState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FormulaEditorStateCopyWith<_FormulaEditorState> get copyWith => __$FormulaEditorStateCopyWithImpl<_FormulaEditorState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FormulaEditorState&&(identical(other.formula, formula) || other.formula == formula)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.isNew, isNew) || other.isNew == isNew)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.showFieldErrors, showFieldErrors) || other.showFieldErrors == showFieldErrors)&&(identical(other.saveSuccess, saveSuccess) || other.saveSuccess == saveSuccess));
}


@override
int get hashCode => Object.hash(runtimeType,formula,isSaving,isNew,errorMessage,showFieldErrors,saveSuccess);

@override
String toString() {
  return 'FormulaEditorState(formula: $formula, isSaving: $isSaving, isNew: $isNew, errorMessage: $errorMessage, showFieldErrors: $showFieldErrors, saveSuccess: $saveSuccess)';
}


}

/// @nodoc
abstract mixin class _$FormulaEditorStateCopyWith<$Res> implements $FormulaEditorStateCopyWith<$Res> {
  factory _$FormulaEditorStateCopyWith(_FormulaEditorState value, $Res Function(_FormulaEditorState) _then) = __$FormulaEditorStateCopyWithImpl;
@override @useResult
$Res call({
 Formula formula, bool isSaving, bool isNew, String? errorMessage, bool showFieldErrors, bool saveSuccess
});


@override $FormulaCopyWith<$Res> get formula;

}
/// @nodoc
class __$FormulaEditorStateCopyWithImpl<$Res>
    implements _$FormulaEditorStateCopyWith<$Res> {
  __$FormulaEditorStateCopyWithImpl(this._self, this._then);

  final _FormulaEditorState _self;
  final $Res Function(_FormulaEditorState) _then;

/// Create a copy of FormulaEditorState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? formula = null,Object? isSaving = null,Object? isNew = null,Object? errorMessage = freezed,Object? showFieldErrors = null,Object? saveSuccess = null,}) {
  return _then(_FormulaEditorState(
formula: null == formula ? _self.formula : formula // ignore: cast_nullable_to_non_nullable
as Formula,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,isNew: null == isNew ? _self.isNew : isNew // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,showFieldErrors: null == showFieldErrors ? _self.showFieldErrors : showFieldErrors // ignore: cast_nullable_to_non_nullable
as bool,saveSuccess: null == saveSuccess ? _self.saveSuccess : saveSuccess // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of FormulaEditorState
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
