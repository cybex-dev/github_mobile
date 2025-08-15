// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'github_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GitHubProfile _$GitHubProfileFromJson(Map<String, dynamic> json) =>
    _GitHubProfile(
      username: json['login'] as String,
      avatarUrl: json['avatar_url'] as String,
      type: $enumDecode(_$ProfileTypeEnumMap, json['type']),
    );

Map<String, dynamic> _$GitHubProfileToJson(_GitHubProfile instance) =>
    <String, dynamic>{
      'login': instance.username,
      'avatar_url': instance.avatarUrl,
      'type': _$ProfileTypeEnumMap[instance.type]!,
    };

const _$ProfileTypeEnumMap = {
  ProfileType.user: 'User',
  ProfileType.organization: 'Organization',
};
