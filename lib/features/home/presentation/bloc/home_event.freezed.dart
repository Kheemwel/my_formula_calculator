// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomeEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeEvent()';
}


}

/// @nodoc
class $HomeEventCopyWith<$Res>  {
$HomeEventCopyWith(HomeEvent _, $Res Function(HomeEvent) __);
}


/// Adds pattern-matching-related methods to [HomeEvent].
extension HomeEventPatterns on HomeEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Started value)?  started,TResult Function( SearchQueryChanged value)?  searchQueryChanged,TResult Function( SortByChanged value)?  sortByChanged,TResult Function( RefreshRequested value)?  refreshRequested,TResult Function( DeleteRequested value)?  deleteRequested,TResult Function( FavoriteToggled value)?  favoriteToggled,TResult Function( ViewModeToggled value)?  viewModeToggled,TResult Function( FormulasUpdated value)?  formulasUpdated,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Started() when started != null:
return started(_that);case SearchQueryChanged() when searchQueryChanged != null:
return searchQueryChanged(_that);case SortByChanged() when sortByChanged != null:
return sortByChanged(_that);case RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case DeleteRequested() when deleteRequested != null:
return deleteRequested(_that);case FavoriteToggled() when favoriteToggled != null:
return favoriteToggled(_that);case ViewModeToggled() when viewModeToggled != null:
return viewModeToggled(_that);case FormulasUpdated() when formulasUpdated != null:
return formulasUpdated(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Started value)  started,required TResult Function( SearchQueryChanged value)  searchQueryChanged,required TResult Function( SortByChanged value)  sortByChanged,required TResult Function( RefreshRequested value)  refreshRequested,required TResult Function( DeleteRequested value)  deleteRequested,required TResult Function( FavoriteToggled value)  favoriteToggled,required TResult Function( ViewModeToggled value)  viewModeToggled,required TResult Function( FormulasUpdated value)  formulasUpdated,}){
final _that = this;
switch (_that) {
case Started():
return started(_that);case SearchQueryChanged():
return searchQueryChanged(_that);case SortByChanged():
return sortByChanged(_that);case RefreshRequested():
return refreshRequested(_that);case DeleteRequested():
return deleteRequested(_that);case FavoriteToggled():
return favoriteToggled(_that);case ViewModeToggled():
return viewModeToggled(_that);case FormulasUpdated():
return formulasUpdated(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Started value)?  started,TResult? Function( SearchQueryChanged value)?  searchQueryChanged,TResult? Function( SortByChanged value)?  sortByChanged,TResult? Function( RefreshRequested value)?  refreshRequested,TResult? Function( DeleteRequested value)?  deleteRequested,TResult? Function( FavoriteToggled value)?  favoriteToggled,TResult? Function( ViewModeToggled value)?  viewModeToggled,TResult? Function( FormulasUpdated value)?  formulasUpdated,}){
final _that = this;
switch (_that) {
case Started() when started != null:
return started(_that);case SearchQueryChanged() when searchQueryChanged != null:
return searchQueryChanged(_that);case SortByChanged() when sortByChanged != null:
return sortByChanged(_that);case RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case DeleteRequested() when deleteRequested != null:
return deleteRequested(_that);case FavoriteToggled() when favoriteToggled != null:
return favoriteToggled(_that);case ViewModeToggled() when viewModeToggled != null:
return viewModeToggled(_that);case FormulasUpdated() when formulasUpdated != null:
return formulasUpdated(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( String query)?  searchQueryChanged,TResult Function( SortOption sortBy)?  sortByChanged,TResult Function()?  refreshRequested,TResult Function( String id)?  deleteRequested,TResult Function( String id,  bool isFavorite)?  favoriteToggled,TResult Function()?  viewModeToggled,TResult Function( List<Formula> formulas)?  formulasUpdated,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Started() when started != null:
return started();case SearchQueryChanged() when searchQueryChanged != null:
return searchQueryChanged(_that.query);case SortByChanged() when sortByChanged != null:
return sortByChanged(_that.sortBy);case RefreshRequested() when refreshRequested != null:
return refreshRequested();case DeleteRequested() when deleteRequested != null:
return deleteRequested(_that.id);case FavoriteToggled() when favoriteToggled != null:
return favoriteToggled(_that.id,_that.isFavorite);case ViewModeToggled() when viewModeToggled != null:
return viewModeToggled();case FormulasUpdated() when formulasUpdated != null:
return formulasUpdated(_that.formulas);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( String query)  searchQueryChanged,required TResult Function( SortOption sortBy)  sortByChanged,required TResult Function()  refreshRequested,required TResult Function( String id)  deleteRequested,required TResult Function( String id,  bool isFavorite)  favoriteToggled,required TResult Function()  viewModeToggled,required TResult Function( List<Formula> formulas)  formulasUpdated,}) {final _that = this;
switch (_that) {
case Started():
return started();case SearchQueryChanged():
return searchQueryChanged(_that.query);case SortByChanged():
return sortByChanged(_that.sortBy);case RefreshRequested():
return refreshRequested();case DeleteRequested():
return deleteRequested(_that.id);case FavoriteToggled():
return favoriteToggled(_that.id,_that.isFavorite);case ViewModeToggled():
return viewModeToggled();case FormulasUpdated():
return formulasUpdated(_that.formulas);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( String query)?  searchQueryChanged,TResult? Function( SortOption sortBy)?  sortByChanged,TResult? Function()?  refreshRequested,TResult? Function( String id)?  deleteRequested,TResult? Function( String id,  bool isFavorite)?  favoriteToggled,TResult? Function()?  viewModeToggled,TResult? Function( List<Formula> formulas)?  formulasUpdated,}) {final _that = this;
switch (_that) {
case Started() when started != null:
return started();case SearchQueryChanged() when searchQueryChanged != null:
return searchQueryChanged(_that.query);case SortByChanged() when sortByChanged != null:
return sortByChanged(_that.sortBy);case RefreshRequested() when refreshRequested != null:
return refreshRequested();case DeleteRequested() when deleteRequested != null:
return deleteRequested(_that.id);case FavoriteToggled() when favoriteToggled != null:
return favoriteToggled(_that.id,_that.isFavorite);case ViewModeToggled() when viewModeToggled != null:
return viewModeToggled();case FormulasUpdated() when formulasUpdated != null:
return formulasUpdated(_that.formulas);case _:
  return null;

}
}

}

/// @nodoc


class Started implements HomeEvent {
  const Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeEvent.started()';
}


}




/// @nodoc


class SearchQueryChanged implements HomeEvent {
  const SearchQueryChanged(this.query);
  

 final  String query;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchQueryChangedCopyWith<SearchQueryChanged> get copyWith => _$SearchQueryChangedCopyWithImpl<SearchQueryChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchQueryChanged&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode => Object.hash(runtimeType,query);

@override
String toString() {
  return 'HomeEvent.searchQueryChanged(query: $query)';
}


}

/// @nodoc
abstract mixin class $SearchQueryChangedCopyWith<$Res> implements $HomeEventCopyWith<$Res> {
  factory $SearchQueryChangedCopyWith(SearchQueryChanged value, $Res Function(SearchQueryChanged) _then) = _$SearchQueryChangedCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class _$SearchQueryChangedCopyWithImpl<$Res>
    implements $SearchQueryChangedCopyWith<$Res> {
  _$SearchQueryChangedCopyWithImpl(this._self, this._then);

  final SearchQueryChanged _self;
  final $Res Function(SearchQueryChanged) _then;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(SearchQueryChanged(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SortByChanged implements HomeEvent {
  const SortByChanged(this.sortBy);
  

 final  SortOption sortBy;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SortByChangedCopyWith<SortByChanged> get copyWith => _$SortByChangedCopyWithImpl<SortByChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SortByChanged&&(identical(other.sortBy, sortBy) || other.sortBy == sortBy));
}


@override
int get hashCode => Object.hash(runtimeType,sortBy);

@override
String toString() {
  return 'HomeEvent.sortByChanged(sortBy: $sortBy)';
}


}

/// @nodoc
abstract mixin class $SortByChangedCopyWith<$Res> implements $HomeEventCopyWith<$Res> {
  factory $SortByChangedCopyWith(SortByChanged value, $Res Function(SortByChanged) _then) = _$SortByChangedCopyWithImpl;
@useResult
$Res call({
 SortOption sortBy
});




}
/// @nodoc
class _$SortByChangedCopyWithImpl<$Res>
    implements $SortByChangedCopyWith<$Res> {
  _$SortByChangedCopyWithImpl(this._self, this._then);

  final SortByChanged _self;
  final $Res Function(SortByChanged) _then;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sortBy = null,}) {
  return _then(SortByChanged(
null == sortBy ? _self.sortBy : sortBy // ignore: cast_nullable_to_non_nullable
as SortOption,
  ));
}


}

/// @nodoc


class RefreshRequested implements HomeEvent {
  const RefreshRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RefreshRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeEvent.refreshRequested()';
}


}




/// @nodoc


class DeleteRequested implements HomeEvent {
  const DeleteRequested(this.id);
  

 final  String id;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeleteRequestedCopyWith<DeleteRequested> get copyWith => _$DeleteRequestedCopyWithImpl<DeleteRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeleteRequested&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'HomeEvent.deleteRequested(id: $id)';
}


}

/// @nodoc
abstract mixin class $DeleteRequestedCopyWith<$Res> implements $HomeEventCopyWith<$Res> {
  factory $DeleteRequestedCopyWith(DeleteRequested value, $Res Function(DeleteRequested) _then) = _$DeleteRequestedCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$DeleteRequestedCopyWithImpl<$Res>
    implements $DeleteRequestedCopyWith<$Res> {
  _$DeleteRequestedCopyWithImpl(this._self, this._then);

  final DeleteRequested _self;
  final $Res Function(DeleteRequested) _then;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(DeleteRequested(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class FavoriteToggled implements HomeEvent {
  const FavoriteToggled(this.id, this.isFavorite);
  

 final  String id;
 final  bool isFavorite;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FavoriteToggledCopyWith<FavoriteToggled> get copyWith => _$FavoriteToggledCopyWithImpl<FavoriteToggled>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FavoriteToggled&&(identical(other.id, id) || other.id == id)&&(identical(other.isFavorite, isFavorite) || other.isFavorite == isFavorite));
}


@override
int get hashCode => Object.hash(runtimeType,id,isFavorite);

@override
String toString() {
  return 'HomeEvent.favoriteToggled(id: $id, isFavorite: $isFavorite)';
}


}

/// @nodoc
abstract mixin class $FavoriteToggledCopyWith<$Res> implements $HomeEventCopyWith<$Res> {
  factory $FavoriteToggledCopyWith(FavoriteToggled value, $Res Function(FavoriteToggled) _then) = _$FavoriteToggledCopyWithImpl;
@useResult
$Res call({
 String id, bool isFavorite
});




}
/// @nodoc
class _$FavoriteToggledCopyWithImpl<$Res>
    implements $FavoriteToggledCopyWith<$Res> {
  _$FavoriteToggledCopyWithImpl(this._self, this._then);

  final FavoriteToggled _self;
  final $Res Function(FavoriteToggled) _then;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? isFavorite = null,}) {
  return _then(FavoriteToggled(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ViewModeToggled implements HomeEvent {
  const ViewModeToggled();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ViewModeToggled);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeEvent.viewModeToggled()';
}


}




/// @nodoc


class FormulasUpdated implements HomeEvent {
  const FormulasUpdated(final  List<Formula> formulas): _formulas = formulas;
  

 final  List<Formula> _formulas;
 List<Formula> get formulas {
  if (_formulas is EqualUnmodifiableListView) return _formulas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_formulas);
}


/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FormulasUpdatedCopyWith<FormulasUpdated> get copyWith => _$FormulasUpdatedCopyWithImpl<FormulasUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FormulasUpdated&&const DeepCollectionEquality().equals(other._formulas, _formulas));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_formulas));

@override
String toString() {
  return 'HomeEvent.formulasUpdated(formulas: $formulas)';
}


}

/// @nodoc
abstract mixin class $FormulasUpdatedCopyWith<$Res> implements $HomeEventCopyWith<$Res> {
  factory $FormulasUpdatedCopyWith(FormulasUpdated value, $Res Function(FormulasUpdated) _then) = _$FormulasUpdatedCopyWithImpl;
@useResult
$Res call({
 List<Formula> formulas
});




}
/// @nodoc
class _$FormulasUpdatedCopyWithImpl<$Res>
    implements $FormulasUpdatedCopyWith<$Res> {
  _$FormulasUpdatedCopyWithImpl(this._self, this._then);

  final FormulasUpdated _self;
  final $Res Function(FormulasUpdated) _then;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? formulas = null,}) {
  return _then(FormulasUpdated(
null == formulas ? _self._formulas : formulas // ignore: cast_nullable_to_non_nullable
as List<Formula>,
  ));
}


}

// dart format on
