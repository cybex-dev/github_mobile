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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( List<GitHubProfile>? profiles)?  searching,TResult Function( List<GitHubProfile> profiles)?  withResults,TResult Function( Failure failure)?  withError,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Searching() when searching != null:
return searching(_that.profiles);case _WithResults() when withResults != null:
return withResults(_that.profiles);case _WithError() when withError != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( List<GitHubProfile>? profiles)  searching,required TResult Function( List<GitHubProfile> profiles)  withResults,required TResult Function( Failure failure)  withError,}) {final _that = this;
switch (_that) {
case _Searching():
return searching(_that.profiles);case _WithResults():
return withResults(_that.profiles);case _WithError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( List<GitHubProfile>? profiles)?  searching,TResult? Function( List<GitHubProfile> profiles)?  withResults,TResult? Function( Failure failure)?  withError,}) {final _that = this;
switch (_that) {
case _Searching() when searching != null:
return searching(_that.profiles);case _WithResults() when withResults != null:
return withResults(_that.profiles);case _WithError() when withError != null:
return withError(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _Searching implements SearchProfilesState {
  const _Searching({final  List<GitHubProfile>? profiles}): _profiles = profiles;
  

 final  List<GitHubProfile>? _profiles;
 List<GitHubProfile>? get profiles {
  final value = _profiles;
  if (value == null) return null;
  if (_profiles is EqualUnmodifiableListView) return _profiles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of SearchProfilesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchingCopyWith<_Searching> get copyWith => __$SearchingCopyWithImpl<_Searching>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Searching&&const DeepCollectionEquality().equals(other._profiles, _profiles));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_profiles));

@override
String toString() {
  return 'SearchProfilesState.searching(profiles: $profiles)';
}


}

/// @nodoc
abstract mixin class _$SearchingCopyWith<$Res> implements $SearchProfilesStateCopyWith<$Res> {
  factory _$SearchingCopyWith(_Searching value, $Res Function(_Searching) _then) = __$SearchingCopyWithImpl;
@useResult
$Res call({
 List<GitHubProfile>? profiles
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
@pragma('vm:prefer-inline') $Res call({Object? profiles = freezed,}) {
  return _then(_Searching(
profiles: freezed == profiles ? _self._profiles : profiles // ignore: cast_nullable_to_non_nullable
as List<GitHubProfile>?,
  ));
}


}

/// @nodoc


class _WithResults implements SearchProfilesState {
  const _WithResults({required final  List<GitHubProfile> profiles}): _profiles = profiles;
  

 final  List<GitHubProfile> _profiles;
 List<GitHubProfile> get profiles {
  if (_profiles is EqualUnmodifiableListView) return _profiles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_profiles);
}


/// Create a copy of SearchProfilesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WithResultsCopyWith<_WithResults> get copyWith => __$WithResultsCopyWithImpl<_WithResults>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WithResults&&const DeepCollectionEquality().equals(other._profiles, _profiles));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_profiles));

@override
String toString() {
  return 'SearchProfilesState.withResults(profiles: $profiles)';
}


}

/// @nodoc
abstract mixin class _$WithResultsCopyWith<$Res> implements $SearchProfilesStateCopyWith<$Res> {
  factory _$WithResultsCopyWith(_WithResults value, $Res Function(_WithResults) _then) = __$WithResultsCopyWithImpl;
@useResult
$Res call({
 List<GitHubProfile> profiles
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
@pragma('vm:prefer-inline') $Res call({Object? profiles = null,}) {
  return _then(_WithResults(
profiles: null == profiles ? _self._profiles : profiles // ignore: cast_nullable_to_non_nullable
as List<GitHubProfile>,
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
