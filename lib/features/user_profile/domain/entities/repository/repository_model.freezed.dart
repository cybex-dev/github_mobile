// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'repository_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RepositoryModel {

@JsonKey(name: 'name') String get name;@JsonKey(name: 'description') String? get description;@JsonKey(name: 'html_url') String get htmlUrl;@JsonKey(name: 'language') String? get language;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'stargazers_count') int get stargazersCount;@JsonKey(name: 'forks_count') int get forksCount;@JsonKey(name: 'watchers') int get watchers;
/// Create a copy of RepositoryModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RepositoryModelCopyWith<RepositoryModel> get copyWith => _$RepositoryModelCopyWithImpl<RepositoryModel>(this as RepositoryModel, _$identity);

  /// Serializes this RepositoryModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RepositoryModel&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.htmlUrl, htmlUrl) || other.htmlUrl == htmlUrl)&&(identical(other.language, language) || other.language == language)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.stargazersCount, stargazersCount) || other.stargazersCount == stargazersCount)&&(identical(other.forksCount, forksCount) || other.forksCount == forksCount)&&(identical(other.watchers, watchers) || other.watchers == watchers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,description,htmlUrl,language,createdAt,stargazersCount,forksCount,watchers);

@override
String toString() {
  return 'RepositoryModel(name: $name, description: $description, htmlUrl: $htmlUrl, language: $language, createdAt: $createdAt, stargazersCount: $stargazersCount, forksCount: $forksCount, watchers: $watchers)';
}


}

/// @nodoc
abstract mixin class $RepositoryModelCopyWith<$Res>  {
  factory $RepositoryModelCopyWith(RepositoryModel value, $Res Function(RepositoryModel) _then) = _$RepositoryModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'name') String name,@JsonKey(name: 'description') String? description,@JsonKey(name: 'html_url') String htmlUrl,@JsonKey(name: 'language') String? language,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'stargazers_count') int stargazersCount,@JsonKey(name: 'forks_count') int forksCount,@JsonKey(name: 'watchers') int watchers
});




}
/// @nodoc
class _$RepositoryModelCopyWithImpl<$Res>
    implements $RepositoryModelCopyWith<$Res> {
  _$RepositoryModelCopyWithImpl(this._self, this._then);

  final RepositoryModel _self;
  final $Res Function(RepositoryModel) _then;

/// Create a copy of RepositoryModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = freezed,Object? htmlUrl = null,Object? language = freezed,Object? createdAt = null,Object? stargazersCount = null,Object? forksCount = null,Object? watchers = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,htmlUrl: null == htmlUrl ? _self.htmlUrl : htmlUrl // ignore: cast_nullable_to_non_nullable
as String,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,stargazersCount: null == stargazersCount ? _self.stargazersCount : stargazersCount // ignore: cast_nullable_to_non_nullable
as int,forksCount: null == forksCount ? _self.forksCount : forksCount // ignore: cast_nullable_to_non_nullable
as int,watchers: null == watchers ? _self.watchers : watchers // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [RepositoryModel].
extension RepositoryModelPatterns on RepositoryModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RepositoryModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RepositoryModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RepositoryModel value)  $default,){
final _that = this;
switch (_that) {
case _RepositoryModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RepositoryModel value)?  $default,){
final _that = this;
switch (_that) {
case _RepositoryModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'name')  String name, @JsonKey(name: 'description')  String? description, @JsonKey(name: 'html_url')  String htmlUrl, @JsonKey(name: 'language')  String? language, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'stargazers_count')  int stargazersCount, @JsonKey(name: 'forks_count')  int forksCount, @JsonKey(name: 'watchers')  int watchers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RepositoryModel() when $default != null:
return $default(_that.name,_that.description,_that.htmlUrl,_that.language,_that.createdAt,_that.stargazersCount,_that.forksCount,_that.watchers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'name')  String name, @JsonKey(name: 'description')  String? description, @JsonKey(name: 'html_url')  String htmlUrl, @JsonKey(name: 'language')  String? language, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'stargazers_count')  int stargazersCount, @JsonKey(name: 'forks_count')  int forksCount, @JsonKey(name: 'watchers')  int watchers)  $default,) {final _that = this;
switch (_that) {
case _RepositoryModel():
return $default(_that.name,_that.description,_that.htmlUrl,_that.language,_that.createdAt,_that.stargazersCount,_that.forksCount,_that.watchers);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'name')  String name, @JsonKey(name: 'description')  String? description, @JsonKey(name: 'html_url')  String htmlUrl, @JsonKey(name: 'language')  String? language, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'stargazers_count')  int stargazersCount, @JsonKey(name: 'forks_count')  int forksCount, @JsonKey(name: 'watchers')  int watchers)?  $default,) {final _that = this;
switch (_that) {
case _RepositoryModel() when $default != null:
return $default(_that.name,_that.description,_that.htmlUrl,_that.language,_that.createdAt,_that.stargazersCount,_that.forksCount,_that.watchers);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RepositoryModel extends RepositoryModel {
   _RepositoryModel({@JsonKey(name: 'name') required this.name, @JsonKey(name: 'description') this.description, @JsonKey(name: 'html_url') required this.htmlUrl, @JsonKey(name: 'language') this.language, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'stargazers_count') required this.stargazersCount, @JsonKey(name: 'forks_count') required this.forksCount, @JsonKey(name: 'watchers') required this.watchers}): super._();
  factory _RepositoryModel.fromJson(Map<String, dynamic> json) => _$RepositoryModelFromJson(json);

@override@JsonKey(name: 'name') final  String name;
@override@JsonKey(name: 'description') final  String? description;
@override@JsonKey(name: 'html_url') final  String htmlUrl;
@override@JsonKey(name: 'language') final  String? language;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'stargazers_count') final  int stargazersCount;
@override@JsonKey(name: 'forks_count') final  int forksCount;
@override@JsonKey(name: 'watchers') final  int watchers;

/// Create a copy of RepositoryModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RepositoryModelCopyWith<_RepositoryModel> get copyWith => __$RepositoryModelCopyWithImpl<_RepositoryModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RepositoryModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RepositoryModel&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.htmlUrl, htmlUrl) || other.htmlUrl == htmlUrl)&&(identical(other.language, language) || other.language == language)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.stargazersCount, stargazersCount) || other.stargazersCount == stargazersCount)&&(identical(other.forksCount, forksCount) || other.forksCount == forksCount)&&(identical(other.watchers, watchers) || other.watchers == watchers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,description,htmlUrl,language,createdAt,stargazersCount,forksCount,watchers);

@override
String toString() {
  return 'RepositoryModel(name: $name, description: $description, htmlUrl: $htmlUrl, language: $language, createdAt: $createdAt, stargazersCount: $stargazersCount, forksCount: $forksCount, watchers: $watchers)';
}


}

/// @nodoc
abstract mixin class _$RepositoryModelCopyWith<$Res> implements $RepositoryModelCopyWith<$Res> {
  factory _$RepositoryModelCopyWith(_RepositoryModel value, $Res Function(_RepositoryModel) _then) = __$RepositoryModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'name') String name,@JsonKey(name: 'description') String? description,@JsonKey(name: 'html_url') String htmlUrl,@JsonKey(name: 'language') String? language,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'stargazers_count') int stargazersCount,@JsonKey(name: 'forks_count') int forksCount,@JsonKey(name: 'watchers') int watchers
});




}
/// @nodoc
class __$RepositoryModelCopyWithImpl<$Res>
    implements _$RepositoryModelCopyWith<$Res> {
  __$RepositoryModelCopyWithImpl(this._self, this._then);

  final _RepositoryModel _self;
  final $Res Function(_RepositoryModel) _then;

/// Create a copy of RepositoryModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = freezed,Object? htmlUrl = null,Object? language = freezed,Object? createdAt = null,Object? stargazersCount = null,Object? forksCount = null,Object? watchers = null,}) {
  return _then(_RepositoryModel(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,htmlUrl: null == htmlUrl ? _self.htmlUrl : htmlUrl // ignore: cast_nullable_to_non_nullable
as String,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,stargazersCount: null == stargazersCount ? _self.stargazersCount : stargazersCount // ignore: cast_nullable_to_non_nullable
as int,forksCount: null == forksCount ? _self.forksCount : forksCount // ignore: cast_nullable_to_non_nullable
as int,watchers: null == watchers ? _self.watchers : watchers // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
