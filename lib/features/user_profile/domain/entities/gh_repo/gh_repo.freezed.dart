// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'gh_repo.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GHRepo {

@JsonKey(name: 'name') String get name;@JsonKey(name: 'description') String get description;@JsonKey(name: 'html_url') String get htmlUrl;@JsonKey(name: 'language') String get language;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'stargazers_count,') int get stargazersCount;@JsonKey(name: 'forks_count,') int get forksCount;@JsonKey(name: 'watchers_count,') int get watchersCount;
/// Create a copy of GHRepo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GHRepoCopyWith<GHRepo> get copyWith => _$GHRepoCopyWithImpl<GHRepo>(this as GHRepo, _$identity);

  /// Serializes this GHRepo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GHRepo&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.htmlUrl, htmlUrl) || other.htmlUrl == htmlUrl)&&(identical(other.language, language) || other.language == language)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.stargazersCount, stargazersCount) || other.stargazersCount == stargazersCount)&&(identical(other.forksCount, forksCount) || other.forksCount == forksCount)&&(identical(other.watchersCount, watchersCount) || other.watchersCount == watchersCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,description,htmlUrl,language,createdAt,stargazersCount,forksCount,watchersCount);

@override
String toString() {
  return 'GHRepo(name: $name, description: $description, htmlUrl: $htmlUrl, language: $language, createdAt: $createdAt, stargazersCount: $stargazersCount, forksCount: $forksCount, watchersCount: $watchersCount)';
}


}

/// @nodoc
abstract mixin class $GHRepoCopyWith<$Res>  {
  factory $GHRepoCopyWith(GHRepo value, $Res Function(GHRepo) _then) = _$GHRepoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'name') String name,@JsonKey(name: 'description') String description,@JsonKey(name: 'html_url') String htmlUrl,@JsonKey(name: 'language') String language,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'stargazers_count,') int stargazersCount,@JsonKey(name: 'forks_count,') int forksCount,@JsonKey(name: 'watchers_count,') int watchersCount
});




}
/// @nodoc
class _$GHRepoCopyWithImpl<$Res>
    implements $GHRepoCopyWith<$Res> {
  _$GHRepoCopyWithImpl(this._self, this._then);

  final GHRepo _self;
  final $Res Function(GHRepo) _then;

/// Create a copy of GHRepo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = null,Object? htmlUrl = null,Object? language = null,Object? createdAt = null,Object? stargazersCount = null,Object? forksCount = null,Object? watchersCount = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,htmlUrl: null == htmlUrl ? _self.htmlUrl : htmlUrl // ignore: cast_nullable_to_non_nullable
as String,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,stargazersCount: null == stargazersCount ? _self.stargazersCount : stargazersCount // ignore: cast_nullable_to_non_nullable
as int,forksCount: null == forksCount ? _self.forksCount : forksCount // ignore: cast_nullable_to_non_nullable
as int,watchersCount: null == watchersCount ? _self.watchersCount : watchersCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [GHRepo].
extension GHRepoPatterns on GHRepo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GHRepo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GHRepo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GHRepo value)  $default,){
final _that = this;
switch (_that) {
case _GHRepo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GHRepo value)?  $default,){
final _that = this;
switch (_that) {
case _GHRepo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'name')  String name, @JsonKey(name: 'description')  String description, @JsonKey(name: 'html_url')  String htmlUrl, @JsonKey(name: 'language')  String language, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'stargazers_count,')  int stargazersCount, @JsonKey(name: 'forks_count,')  int forksCount, @JsonKey(name: 'watchers_count,')  int watchersCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GHRepo() when $default != null:
return $default(_that.name,_that.description,_that.htmlUrl,_that.language,_that.createdAt,_that.stargazersCount,_that.forksCount,_that.watchersCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'name')  String name, @JsonKey(name: 'description')  String description, @JsonKey(name: 'html_url')  String htmlUrl, @JsonKey(name: 'language')  String language, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'stargazers_count,')  int stargazersCount, @JsonKey(name: 'forks_count,')  int forksCount, @JsonKey(name: 'watchers_count,')  int watchersCount)  $default,) {final _that = this;
switch (_that) {
case _GHRepo():
return $default(_that.name,_that.description,_that.htmlUrl,_that.language,_that.createdAt,_that.stargazersCount,_that.forksCount,_that.watchersCount);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'name')  String name, @JsonKey(name: 'description')  String description, @JsonKey(name: 'html_url')  String htmlUrl, @JsonKey(name: 'language')  String language, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'stargazers_count,')  int stargazersCount, @JsonKey(name: 'forks_count,')  int forksCount, @JsonKey(name: 'watchers_count,')  int watchersCount)?  $default,) {final _that = this;
switch (_that) {
case _GHRepo() when $default != null:
return $default(_that.name,_that.description,_that.htmlUrl,_that.language,_that.createdAt,_that.stargazersCount,_that.forksCount,_that.watchersCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GHRepo extends GHRepo {
   _GHRepo({@JsonKey(name: 'name') required this.name, @JsonKey(name: 'description') required this.description, @JsonKey(name: 'html_url') required this.htmlUrl, @JsonKey(name: 'language') required this.language, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'stargazers_count,') required this.stargazersCount, @JsonKey(name: 'forks_count,') required this.forksCount, @JsonKey(name: 'watchers_count,') required this.watchersCount}): super._();
  factory _GHRepo.fromJson(Map<String, dynamic> json) => _$GHRepoFromJson(json);

@override@JsonKey(name: 'name') final  String name;
@override@JsonKey(name: 'description') final  String description;
@override@JsonKey(name: 'html_url') final  String htmlUrl;
@override@JsonKey(name: 'language') final  String language;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'stargazers_count,') final  int stargazersCount;
@override@JsonKey(name: 'forks_count,') final  int forksCount;
@override@JsonKey(name: 'watchers_count,') final  int watchersCount;

/// Create a copy of GHRepo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GHRepoCopyWith<_GHRepo> get copyWith => __$GHRepoCopyWithImpl<_GHRepo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GHRepoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GHRepo&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.htmlUrl, htmlUrl) || other.htmlUrl == htmlUrl)&&(identical(other.language, language) || other.language == language)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.stargazersCount, stargazersCount) || other.stargazersCount == stargazersCount)&&(identical(other.forksCount, forksCount) || other.forksCount == forksCount)&&(identical(other.watchersCount, watchersCount) || other.watchersCount == watchersCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,description,htmlUrl,language,createdAt,stargazersCount,forksCount,watchersCount);

@override
String toString() {
  return 'GHRepo(name: $name, description: $description, htmlUrl: $htmlUrl, language: $language, createdAt: $createdAt, stargazersCount: $stargazersCount, forksCount: $forksCount, watchersCount: $watchersCount)';
}


}

/// @nodoc
abstract mixin class _$GHRepoCopyWith<$Res> implements $GHRepoCopyWith<$Res> {
  factory _$GHRepoCopyWith(_GHRepo value, $Res Function(_GHRepo) _then) = __$GHRepoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'name') String name,@JsonKey(name: 'description') String description,@JsonKey(name: 'html_url') String htmlUrl,@JsonKey(name: 'language') String language,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'stargazers_count,') int stargazersCount,@JsonKey(name: 'forks_count,') int forksCount,@JsonKey(name: 'watchers_count,') int watchersCount
});




}
/// @nodoc
class __$GHRepoCopyWithImpl<$Res>
    implements _$GHRepoCopyWith<$Res> {
  __$GHRepoCopyWithImpl(this._self, this._then);

  final _GHRepo _self;
  final $Res Function(_GHRepo) _then;

/// Create a copy of GHRepo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = null,Object? htmlUrl = null,Object? language = null,Object? createdAt = null,Object? stargazersCount = null,Object? forksCount = null,Object? watchersCount = null,}) {
  return _then(_GHRepo(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,htmlUrl: null == htmlUrl ? _self.htmlUrl : htmlUrl // ignore: cast_nullable_to_non_nullable
as String,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,stargazersCount: null == stargazersCount ? _self.stargazersCount : stargazersCount // ignore: cast_nullable_to_non_nullable
as int,forksCount: null == forksCount ? _self.forksCount : forksCount // ignore: cast_nullable_to_non_nullable
as int,watchersCount: null == watchersCount ? _self.watchersCount : watchersCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
