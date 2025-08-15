// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_search_model_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
UserSearchModelResponse _$UserSearchModelResponseFromJson(
  Map<String, dynamic> json
) {
    return _GHUserSearchModel.fromJson(
      json
    );
}

/// @nodoc
mixin _$UserSearchModelResponse {

@JsonKey(name: 'total_count') int get totalCount;@JsonKey(name: 'items') List<UserSearchModel> get items;
/// Create a copy of UserSearchModelResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserSearchModelResponseCopyWith<UserSearchModelResponse> get copyWith => _$UserSearchModelResponseCopyWithImpl<UserSearchModelResponse>(this as UserSearchModelResponse, _$identity);

  /// Serializes this UserSearchModelResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserSearchModelResponse&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&const DeepCollectionEquality().equals(other.items, items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalCount,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'UserSearchModelResponse(totalCount: $totalCount, items: $items)';
}


}

/// @nodoc
abstract mixin class $UserSearchModelResponseCopyWith<$Res>  {
  factory $UserSearchModelResponseCopyWith(UserSearchModelResponse value, $Res Function(UserSearchModelResponse) _then) = _$UserSearchModelResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'total_count') int totalCount,@JsonKey(name: 'items') List<UserSearchModel> items
});




}
/// @nodoc
class _$UserSearchModelResponseCopyWithImpl<$Res>
    implements $UserSearchModelResponseCopyWith<$Res> {
  _$UserSearchModelResponseCopyWithImpl(this._self, this._then);

  final UserSearchModelResponse _self;
  final $Res Function(UserSearchModelResponse) _then;

/// Create a copy of UserSearchModelResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalCount = null,Object? items = null,}) {
  return _then(_self.copyWith(
totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<UserSearchModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [UserSearchModelResponse].
extension UserSearchModelResponsePatterns on UserSearchModelResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GHUserSearchModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GHUserSearchModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GHUserSearchModel value)  $default,){
final _that = this;
switch (_that) {
case _GHUserSearchModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GHUserSearchModel value)?  $default,){
final _that = this;
switch (_that) {
case _GHUserSearchModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'total_count')  int totalCount, @JsonKey(name: 'items')  List<UserSearchModel> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GHUserSearchModel() when $default != null:
return $default(_that.totalCount,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'total_count')  int totalCount, @JsonKey(name: 'items')  List<UserSearchModel> items)  $default,) {final _that = this;
switch (_that) {
case _GHUserSearchModel():
return $default(_that.totalCount,_that.items);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'total_count')  int totalCount, @JsonKey(name: 'items')  List<UserSearchModel> items)?  $default,) {final _that = this;
switch (_that) {
case _GHUserSearchModel() when $default != null:
return $default(_that.totalCount,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GHUserSearchModel extends UserSearchModelResponse {
   _GHUserSearchModel({@JsonKey(name: 'total_count') required this.totalCount, @JsonKey(name: 'items') required final  List<UserSearchModel> items}): _items = items,super._();
  factory _GHUserSearchModel.fromJson(Map<String, dynamic> json) => _$GHUserSearchModelFromJson(json);

@override@JsonKey(name: 'total_count') final  int totalCount;
 final  List<UserSearchModel> _items;
@override@JsonKey(name: 'items') List<UserSearchModel> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of UserSearchModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GHUserSearchModelCopyWith<_GHUserSearchModel> get copyWith => __$GHUserSearchModelCopyWithImpl<_GHUserSearchModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GHUserSearchModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GHUserSearchModel&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&const DeepCollectionEquality().equals(other._items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalCount,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'UserSearchModelResponse(totalCount: $totalCount, items: $items)';
}


}

/// @nodoc
abstract mixin class _$GHUserSearchModelCopyWith<$Res> implements $UserSearchModelResponseCopyWith<$Res> {
  factory _$GHUserSearchModelCopyWith(_GHUserSearchModel value, $Res Function(_GHUserSearchModel) _then) = __$GHUserSearchModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'total_count') int totalCount,@JsonKey(name: 'items') List<UserSearchModel> items
});




}
/// @nodoc
class __$GHUserSearchModelCopyWithImpl<$Res>
    implements _$GHUserSearchModelCopyWith<$Res> {
  __$GHUserSearchModelCopyWithImpl(this._self, this._then);

  final _GHUserSearchModel _self;
  final $Res Function(_GHUserSearchModel) _then;

/// Create a copy of UserSearchModelResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalCount = null,Object? items = null,}) {
  return _then(_GHUserSearchModel(
totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<UserSearchModel>,
  ));
}


}

// dart format on
