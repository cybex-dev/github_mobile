// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'github_api_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GitHubApiParams _$GitHubApiParamsFromJson(Map<String, dynamic> json) =>
    GitHubApiParams(
      page: (json['page'] as num?)?.toInt() ?? 1,
      perPage: (json['perPage'] as num?)?.toInt() ?? 100,
    );

Map<String, dynamic> _$GitHubApiParamsToJson(GitHubApiParams instance) =>
    <String, dynamic>{'page': instance.page, 'perPage': instance.perPage};
