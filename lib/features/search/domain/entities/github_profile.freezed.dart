// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'github_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GitHubProfile {

@JsonKey(name: 'login') String get username;@JsonKey(name: 'avatar_url') String get avatarUrl;@JsonKey(name: 'type') ProfileType get type;
/// Create a copy of GitHubProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GitHubProfileCopyWith<GitHubProfile> get copyWith => _$GitHubProfileCopyWithImpl<GitHubProfile>(this as GitHubProfile, _$identity);

  /// Serializes this GitHubProfile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GitHubProfile&&(identical(other.username, username) || other.username == username)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,username,avatarUrl,type);

@override
String toString() {
  return 'GitHubProfile(username: $username, avatarUrl: $avatarUrl, type: $type)';
}


}

/// @nodoc
abstract mixin class $GitHubProfileCopyWith<$Res>  {
  factory $GitHubProfileCopyWith(GitHubProfile value, $Res Function(GitHubProfile) _then) = _$GitHubProfileCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'login') String username,@JsonKey(name: 'avatar_url') String avatarUrl,@JsonKey(name: 'type') ProfileType type
});




}
/// @nodoc
class _$GitHubProfileCopyWithImpl<$Res>
    implements $GitHubProfileCopyWith<$Res> {
  _$GitHubProfileCopyWithImpl(this._self, this._then);

  final GitHubProfile _self;
  final $Res Function(GitHubProfile) _then;

/// Create a copy of GitHubProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? username = null,Object? avatarUrl = null,Object? type = null,}) {
  return _then(_self.copyWith(
username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: null == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ProfileType,
  ));
}

}


/// Adds pattern-matching-related methods to [GitHubProfile].
extension GitHubProfilePatterns on GitHubProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GitHubProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GitHubProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GitHubProfile value)  $default,){
final _that = this;
switch (_that) {
case _GitHubProfile():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GitHubProfile value)?  $default,){
final _that = this;
switch (_that) {
case _GitHubProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'login')  String username, @JsonKey(name: 'avatar_url')  String avatarUrl, @JsonKey(name: 'type')  ProfileType type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GitHubProfile() when $default != null:
return $default(_that.username,_that.avatarUrl,_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'login')  String username, @JsonKey(name: 'avatar_url')  String avatarUrl, @JsonKey(name: 'type')  ProfileType type)  $default,) {final _that = this;
switch (_that) {
case _GitHubProfile():
return $default(_that.username,_that.avatarUrl,_that.type);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'login')  String username, @JsonKey(name: 'avatar_url')  String avatarUrl, @JsonKey(name: 'type')  ProfileType type)?  $default,) {final _that = this;
switch (_that) {
case _GitHubProfile() when $default != null:
return $default(_that.username,_that.avatarUrl,_that.type);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GitHubProfile extends GitHubProfile {
   _GitHubProfile({@JsonKey(name: 'login') required this.username, @JsonKey(name: 'avatar_url') required this.avatarUrl, @JsonKey(name: 'type') required this.type}): super._();
  factory _GitHubProfile.fromJson(Map<String, dynamic> json) => _$GitHubProfileFromJson(json);

@override@JsonKey(name: 'login') final  String username;
@override@JsonKey(name: 'avatar_url') final  String avatarUrl;
@override@JsonKey(name: 'type') final  ProfileType type;

/// Create a copy of GitHubProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GitHubProfileCopyWith<_GitHubProfile> get copyWith => __$GitHubProfileCopyWithImpl<_GitHubProfile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GitHubProfileToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GitHubProfile&&(identical(other.username, username) || other.username == username)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,username,avatarUrl,type);

@override
String toString() {
  return 'GitHubProfile(username: $username, avatarUrl: $avatarUrl, type: $type)';
}


}

/// @nodoc
abstract mixin class _$GitHubProfileCopyWith<$Res> implements $GitHubProfileCopyWith<$Res> {
  factory _$GitHubProfileCopyWith(_GitHubProfile value, $Res Function(_GitHubProfile) _then) = __$GitHubProfileCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'login') String username,@JsonKey(name: 'avatar_url') String avatarUrl,@JsonKey(name: 'type') ProfileType type
});




}
/// @nodoc
class __$GitHubProfileCopyWithImpl<$Res>
    implements _$GitHubProfileCopyWith<$Res> {
  __$GitHubProfileCopyWithImpl(this._self, this._then);

  final _GitHubProfile _self;
  final $Res Function(_GitHubProfile) _then;

/// Create a copy of GitHubProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? username = null,Object? avatarUrl = null,Object? type = null,}) {
  return _then(_GitHubProfile(
username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: null == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ProfileType,
  ));
}


}

// dart format on
