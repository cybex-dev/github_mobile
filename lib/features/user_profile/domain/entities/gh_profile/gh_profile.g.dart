// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gh_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GHProfile _$GHProfileFromJson(Map<String, dynamic> json) => _GHProfile(
  username: json['login'] as String,
  avatarUrl: json['avatar_url'] as String?,
  type: $enumDecode(_$ProfileTypeEnumMap, json['type']),
  name: json['name'] as String?,
  bio: json['bio'] as String?,
  followers: (json['followers'] as num).toInt(),
  following: (json['following'] as num).toInt(),
  publicGists: (json['public_gists'] as num).toInt(),
  publicRepos: (json['public_repos'] as num).toInt(),
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$GHProfileToJson(_GHProfile instance) =>
    <String, dynamic>{
      'login': instance.username,
      'avatar_url': instance.avatarUrl,
      'type': _$ProfileTypeEnumMap[instance.type]!,
      'name': instance.name,
      'bio': instance.bio,
      'followers': instance.followers,
      'following': instance.following,
      'public_gists': instance.publicGists,
      'public_repos': instance.publicRepos,
      'created_at': instance.createdAt.toIso8601String(),
    };

const _$ProfileTypeEnumMap = {
  ProfileType.user: 'User',
  ProfileType.organization: 'Organization',
};
