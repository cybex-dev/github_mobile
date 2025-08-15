// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_search_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserSearchModel _$UserSearchModelFromJson(Map<String, dynamic> json) =>
    _UserSearchModel(
      username: json['login'] as String,
      avatarUrl: json['avatar_url'] as String,
      type: $enumDecode(_$ProfileTypeEnumMap, json['type']),
    );

Map<String, dynamic> _$UserSearchModelToJson(_UserSearchModel instance) =>
    <String, dynamic>{
      'login': instance.username,
      'avatar_url': instance.avatarUrl,
      'type': _$ProfileTypeEnumMap[instance.type]!,
    };

const _$ProfileTypeEnumMap = {
  ProfileType.user: 'User',
  ProfileType.organization: 'Organization',
};
