// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'data_management_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DataManagementEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DataManagementEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DataManagementEvent()';
}


}

/// @nodoc
class $DataManagementEventCopyWith<$Res>  {
$DataManagementEventCopyWith(DataManagementEvent _, $Res Function(DataManagementEvent) __);
}


/// Adds pattern-matching-related methods to [DataManagementEvent].
extension DataManagementEventPatterns on DataManagementEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ImportRequested value)?  importRequested,TResult Function( ExportRequested value)?  exportRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ImportRequested() when importRequested != null:
return importRequested(_that);case ExportRequested() when exportRequested != null:
return exportRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ImportRequested value)  importRequested,required TResult Function( ExportRequested value)  exportRequested,}){
final _that = this;
switch (_that) {
case ImportRequested():
return importRequested(_that);case ExportRequested():
return exportRequested(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ImportRequested value)?  importRequested,TResult? Function( ExportRequested value)?  exportRequested,}){
final _that = this;
switch (_that) {
case ImportRequested() when importRequested != null:
return importRequested(_that);case ExportRequested() when exportRequested != null:
return exportRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  importRequested,TResult Function()?  exportRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ImportRequested() when importRequested != null:
return importRequested();case ExportRequested() when exportRequested != null:
return exportRequested();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  importRequested,required TResult Function()  exportRequested,}) {final _that = this;
switch (_that) {
case ImportRequested():
return importRequested();case ExportRequested():
return exportRequested();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  importRequested,TResult? Function()?  exportRequested,}) {final _that = this;
switch (_that) {
case ImportRequested() when importRequested != null:
return importRequested();case ExportRequested() when exportRequested != null:
return exportRequested();case _:
  return null;

}
}

}

/// @nodoc


class ImportRequested implements DataManagementEvent {
  const ImportRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DataManagementEvent.importRequested()';
}


}




/// @nodoc


class ExportRequested implements DataManagementEvent {
  const ExportRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExportRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DataManagementEvent.exportRequested()';
}


}




// dart format on
