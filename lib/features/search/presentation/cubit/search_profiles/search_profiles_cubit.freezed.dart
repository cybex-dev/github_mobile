// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_profiles_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SearchProfilesState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchProfilesState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SearchProfilesState()';
}


}

/// @nodoc
class $SearchProfilesStateCopyWith<$Res>  {
$SearchProfilesStateCopyWith(SearchProfilesState _, $Res Function(SearchProfilesState) __);
}


/// Adds pattern-matching-related methods to [SearchProfilesState].
extension SearchProfilesStatePatterns on SearchProfilesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Searching value)?  searching,TResult Function( _WithResults value)?  withResults,TResult Function( _WithError value)?  withError,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Searching() when searching != null:
return searching(_that);case _WithResults() when withResults != null:
return withResults(_that);case _WithError() when withError != null:
return withError(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Searching value)  searching,required TResult Function( _WithResults value)  withResults,required TResult Function( _WithError value)  withError,}){
final _that = this;
switch (_that) {
case _Searching():
return searching(_that);case _WithResults():
return withResults(_that);case _WithError():
return withError(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Searching value)?  searching,TResult? Function( _WithResults value)?  withResults,TResult? Function( _WithError value)?  withError,}){
final _that = this;
switch (_that) {
case _Searching() when searching != null:
return searching(_that);case _WithResults() when withResults != null:
return withResults(_that);case _WithError() when withError != null:
return withError(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String query,  List<UserSearchModel>? currentResults,  int? totalCount,  bool loadingMore)?  searching,TResult Function( String query,  List<UserSearchModel> searchResults,  int totalCount)?  withResults,TResult Function( Failure failure)?  withError,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Searching() when searching != null:
return searching(_that.query,_that.currentResults,_that.totalCount,_that.loadingMore);case _WithResults() when withResults != null:
return withResults(_that.query,_that.searchResults,_that.totalCount);case _WithError() when withError != null:
return withError(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String query,  List<UserSearchModel>? currentResults,  int? totalCount,  bool loadingMore)  searching,required TResult Function( String query,  List<UserSearchModel> searchResults,  int totalCount)  withResults,required TResult Function( Failure failure)  withError,}) {final _that = this;
switch (_that) {
case _Searching():
return searching(_that.query,_that.currentResults,_that.totalCount,_that.loadingMore);case _WithResults():
return withResults(_that.query,_that.searchResults,_that.totalCount);case _WithError():
return withError(_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String query,  List<UserSearchModel>? currentResults,  int? totalCount,  bool loadingMore)?  searching,TResult? Function( String query,  List<UserSearchModel> searchResults,  int totalCount)?  withResults,TResult? Function( Failure failure)?  withError,}) {final _that = this;
switch (_that) {
case _Searching() when searching != null:
return searching(_that.query,_that.currentResults,_that.totalCount,_that.loadingMore);case _WithResults() when withResults != null:
return withResults(_that.query,_that.searchResults,_that.totalCount);case _WithError() when withError != null:
return withError(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _Searching implements SearchProfilesState {
  const _Searching({required this.query, final  List<UserSearchModel>? currentResults, this.totalCount, this.loadingMore = false}): _currentResults = currentResults;
  

 final  String query;
 final  List<UserSearchModel>? _currentResults;
 List<UserSearchModel>? get currentResults {
  final value = _currentResults;
  if (value == null) return null;
  if (_currentResults is EqualUnmodifiableListView) return _currentResults;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  int? totalCount;
@JsonKey() final  bool loadingMore;

/// Create a copy of SearchProfilesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchingCopyWith<_Searching> get copyWith => __$SearchingCopyWithImpl<_Searching>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Searching&&(identical(other.query, query) || other.query == query)&&const DeepCollectionEquality().equals(other._currentResults, _currentResults)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&(identical(other.loadingMore, loadingMore) || other.loadingMore == loadingMore));
}


@override
int get hashCode => Object.hash(runtimeType,query,const DeepCollectionEquality().hash(_currentResults),totalCount,loadingMore);

@override
String toString() {
  return 'SearchProfilesState.searching(query: $query, currentResults: $currentResults, totalCount: $totalCount, loadingMore: $loadingMore)';
}


}

/// @nodoc
abstract mixin class _$SearchingCopyWith<$Res> implements $SearchProfilesStateCopyWith<$Res> {
  factory _$SearchingCopyWith(_Searching value, $Res Function(_Searching) _then) = __$SearchingCopyWithImpl;
@useResult
$Res call({
 String query, List<UserSearchModel>? currentResults, int? totalCount, bool loadingMore
});




}
/// @nodoc
class __$SearchingCopyWithImpl<$Res>
    implements _$SearchingCopyWith<$Res> {
  __$SearchingCopyWithImpl(this._self, this._then);

  final _Searching _self;
  final $Res Function(_Searching) _then;

/// Create a copy of SearchProfilesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,Object? currentResults = freezed,Object? totalCount = freezed,Object? loadingMore = null,}) {
  return _then(_Searching(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,currentResults: freezed == currentResults ? _self._currentResults : currentResults // ignore: cast_nullable_to_non_nullable
as List<UserSearchModel>?,totalCount: freezed == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int?,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _WithResults implements SearchProfilesState {
  const _WithResults({required this.query, required final  List<UserSearchModel> searchResults, required this.totalCount}): _searchResults = searchResults;
  

 final  String query;
 final  List<UserSearchModel> _searchResults;
 List<UserSearchModel> get searchResults {
  if (_searchResults is EqualUnmodifiableListView) return _searchResults;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_searchResults);
}

 final  int totalCount;

/// Create a copy of SearchProfilesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WithResultsCopyWith<_WithResults> get copyWith => __$WithResultsCopyWithImpl<_WithResults>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WithResults&&(identical(other.query, query) || other.query == query)&&const DeepCollectionEquality().equals(other._searchResults, _searchResults)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount));
}


@override
int get hashCode => Object.hash(runtimeType,query,const DeepCollectionEquality().hash(_searchResults),totalCount);

@override
String toString() {
  return 'SearchProfilesState.withResults(query: $query, searchResults: $searchResults, totalCount: $totalCount)';
}


}

/// @nodoc
abstract mixin class _$WithResultsCopyWith<$Res> implements $SearchProfilesStateCopyWith<$Res> {
  factory _$WithResultsCopyWith(_WithResults value, $Res Function(_WithResults) _then) = __$WithResultsCopyWithImpl;
@useResult
$Res call({
 String query, List<UserSearchModel> searchResults, int totalCount
});




}
/// @nodoc
class __$WithResultsCopyWithImpl<$Res>
    implements _$WithResultsCopyWith<$Res> {
  __$WithResultsCopyWithImpl(this._self, this._then);

  final _WithResults _self;
  final $Res Function(_WithResults) _then;

/// Create a copy of SearchProfilesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,Object? searchResults = null,Object? totalCount = null,}) {
  return _then(_WithResults(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,searchResults: null == searchResults ? _self._searchResults : searchResults // ignore: cast_nullable_to_non_nullable
as List<UserSearchModel>,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _WithError implements SearchProfilesState {
  const _WithError({required this.failure});
  

 final  Failure failure;

/// Create a copy of SearchProfilesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WithErrorCopyWith<_WithError> get copyWith => __$WithErrorCopyWithImpl<_WithError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WithError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,failure);

@override
String toString() {
  return 'SearchProfilesState.withError(failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$WithErrorCopyWith<$Res> implements $SearchProfilesStateCopyWith<$Res> {
  factory _$WithErrorCopyWith(_WithError value, $Res Function(_WithError) _then) = __$WithErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});




}
/// @nodoc
class __$WithErrorCopyWithImpl<$Res>
    implements _$WithErrorCopyWith<$Res> {
  __$WithErrorCopyWithImpl(this._self, this._then);

  final _WithError _self;
  final $Res Function(_WithError) _then;

/// Create a copy of SearchProfilesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(_WithError(
failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}


}

// dart format on
