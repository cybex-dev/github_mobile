// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_account_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserAccountModel {

@JsonKey(name: 'login') String get username;@JsonKey(name: 'avatar_url') String? get avatarUrl;@JsonKey(name: 'type') ProfileType get type;@JsonKey(name: 'name') String? get name;@JsonKey(name: 'bio') String? get bio;@JsonKey(name: 'followers') int get followers;@JsonKey(name: 'following') int get following;@JsonKey(name: 'public_gists') int get publicGists;@JsonKey(name: 'public_repos') int get publicRepos;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of UserAccountModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserAccountModelCopyWith<UserAccountModel> get copyWith => _$UserAccountModelCopyWithImpl<UserAccountModel>(this as UserAccountModel, _$identity);

  /// Serializes this UserAccountModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserAccountModel&&(identical(other.username, username) || other.username == username)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.type, type) || other.type == type)&&(identical(other.name, name) || other.name == name)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.followers, followers) || other.followers == followers)&&(identical(other.following, following) || other.following == following)&&(identical(other.publicGists, publicGists) || other.publicGists == publicGists)&&(identical(other.publicRepos, publicRepos) || other.publicRepos == publicRepos)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,username,avatarUrl,type,name,bio,followers,following,publicGists,publicRepos,createdAt);

@override
String toString() {
  return 'UserAccountModel(username: $username, avatarUrl: $avatarUrl, type: $type, name: $name, bio: $bio, followers: $followers, following: $following, publicGists: $publicGists, publicRepos: $publicRepos, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $UserAccountModelCopyWith<$Res>  {
  factory $UserAccountModelCopyWith(UserAccountModel value, $Res Function(UserAccountModel) _then) = _$UserAccountModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'login') String username,@JsonKey(name: 'avatar_url') String? avatarUrl,@JsonKey(name: 'type') ProfileType type,@JsonKey(name: 'name') String? name,@JsonKey(name: 'bio') String? bio,@JsonKey(name: 'followers') int followers,@JsonKey(name: 'following') int following,@JsonKey(name: 'public_gists') int publicGists,@JsonKey(name: 'public_repos') int publicRepos,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$UserAccountModelCopyWithImpl<$Res>
    implements $UserAccountModelCopyWith<$Res> {
  _$UserAccountModelCopyWithImpl(this._self, this._then);

  final UserAccountModel _self;
  final $Res Function(UserAccountModel) _then;

/// Create a copy of UserAccountModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? username = null,Object? avatarUrl = freezed,Object? type = null,Object? name = freezed,Object? bio = freezed,Object? followers = null,Object? following = null,Object? publicGists = null,Object? publicRepos = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ProfileType,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,followers: null == followers ? _self.followers : followers // ignore: cast_nullable_to_non_nullable
as int,following: null == following ? _self.following : following // ignore: cast_nullable_to_non_nullable
as int,publicGists: null == publicGists ? _self.publicGists : publicGists // ignore: cast_nullable_to_non_nullable
as int,publicRepos: null == publicRepos ? _self.publicRepos : publicRepos // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [UserAccountModel].
extension UserAccountModelPatterns on UserAccountModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserAccountModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserAccountModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserAccountModel value)  $default,){
final _that = this;
switch (_that) {
case _UserAccountModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserAccountModel value)?  $default,){
final _that = this;
switch (_that) {
case _UserAccountModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'login')  String username, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'type')  ProfileType type, @JsonKey(name: 'name')  String? name, @JsonKey(name: 'bio')  String? bio, @JsonKey(name: 'followers')  int followers, @JsonKey(name: 'following')  int following, @JsonKey(name: 'public_gists')  int publicGists, @JsonKey(name: 'public_repos')  int publicRepos, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserAccountModel() when $default != null:
return $default(_that.username,_that.avatarUrl,_that.type,_that.name,_that.bio,_that.followers,_that.following,_that.publicGists,_that.publicRepos,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'login')  String username, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'type')  ProfileType type, @JsonKey(name: 'name')  String? name, @JsonKey(name: 'bio')  String? bio, @JsonKey(name: 'followers')  int followers, @JsonKey(name: 'following')  int following, @JsonKey(name: 'public_gists')  int publicGists, @JsonKey(name: 'public_repos')  int publicRepos, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _UserAccountModel():
return $default(_that.username,_that.avatarUrl,_that.type,_that.name,_that.bio,_that.followers,_that.following,_that.publicGists,_that.publicRepos,_that.createdAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'login')  String username, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'type')  ProfileType type, @JsonKey(name: 'name')  String? name, @JsonKey(name: 'bio')  String? bio, @JsonKey(name: 'followers')  int followers, @JsonKey(name: 'following')  int following, @JsonKey(name: 'public_gists')  int publicGists, @JsonKey(name: 'public_repos')  int publicRepos, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _UserAccountModel() when $default != null:
return $default(_that.username,_that.avatarUrl,_that.type,_that.name,_that.bio,_that.followers,_that.following,_that.publicGists,_that.publicRepos,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserAccountModel extends UserAccountModel {
   _UserAccountModel({@JsonKey(name: 'login') required this.username, @JsonKey(name: 'avatar_url') this.avatarUrl, @JsonKey(name: 'type') required this.type, @JsonKey(name: 'name') this.name, @JsonKey(name: 'bio') this.bio, @JsonKey(name: 'followers') required this.followers, @JsonKey(name: 'following') required this.following, @JsonKey(name: 'public_gists') required this.publicGists, @JsonKey(name: 'public_repos') required this.publicRepos, @JsonKey(name: 'created_at') required this.createdAt}): super._();
  factory _UserAccountModel.fromJson(Map<String, dynamic> json) => _$UserAccountModelFromJson(json);

@override@JsonKey(name: 'login') final  String username;
@override@JsonKey(name: 'avatar_url') final  String? avatarUrl;
@override@JsonKey(name: 'type') final  ProfileType type;
@override@JsonKey(name: 'name') final  String? name;
@override@JsonKey(name: 'bio') final  String? bio;
@override@JsonKey(name: 'followers') final  int followers;
@override@JsonKey(name: 'following') final  int following;
@override@JsonKey(name: 'public_gists') final  int publicGists;
@override@JsonKey(name: 'public_repos') final  int publicRepos;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of UserAccountModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserAccountModelCopyWith<_UserAccountModel> get copyWith => __$UserAccountModelCopyWithImpl<_UserAccountModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserAccountModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserAccountModel&&(identical(other.username, username) || other.username == username)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.type, type) || other.type == type)&&(identical(other.name, name) || other.name == name)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.followers, followers) || other.followers == followers)&&(identical(other.following, following) || other.following == following)&&(identical(other.publicGists, publicGists) || other.publicGists == publicGists)&&(identical(other.publicRepos, publicRepos) || other.publicRepos == publicRepos)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,username,avatarUrl,type,name,bio,followers,following,publicGists,publicRepos,createdAt);

@override
String toString() {
  return 'UserAccountModel(username: $username, avatarUrl: $avatarUrl, type: $type, name: $name, bio: $bio, followers: $followers, following: $following, publicGists: $publicGists, publicRepos: $publicRepos, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$UserAccountModelCopyWith<$Res> implements $UserAccountModelCopyWith<$Res> {
  factory _$UserAccountModelCopyWith(_UserAccountModel value, $Res Function(_UserAccountModel) _then) = __$UserAccountModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'login') String username,@JsonKey(name: 'avatar_url') String? avatarUrl,@JsonKey(name: 'type') ProfileType type,@JsonKey(name: 'name') String? name,@JsonKey(name: 'bio') String? bio,@JsonKey(name: 'followers') int followers,@JsonKey(name: 'following') int following,@JsonKey(name: 'public_gists') int publicGists,@JsonKey(name: 'public_repos') int publicRepos,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$UserAccountModelCopyWithImpl<$Res>
    implements _$UserAccountModelCopyWith<$Res> {
  __$UserAccountModelCopyWithImpl(this._self, this._then);

  final _UserAccountModel _self;
  final $Res Function(_UserAccountModel) _then;

/// Create a copy of UserAccountModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? username = null,Object? avatarUrl = freezed,Object? type = null,Object? name = freezed,Object? bio = freezed,Object? followers = null,Object? following = null,Object? publicGists = null,Object? publicRepos = null,Object? createdAt = null,}) {
  return _then(_UserAccountModel(
username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ProfileType,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,followers: null == followers ? _self.followers : followers // ignore: cast_nullable_to_non_nullable
as int,following: null == following ? _self.following : following // ignore: cast_nullable_to_non_nullable
as int,publicGists: null == publicGists ? _self.publicGists : publicGists // ignore: cast_nullable_to_non_nullable
as int,publicRepos: null == publicRepos ? _self.publicRepos : publicRepos // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
