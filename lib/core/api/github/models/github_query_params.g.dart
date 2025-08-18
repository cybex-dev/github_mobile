// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'github_query_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GitHubQueryParams _$GitHubQueryParamsFromJson(Map<String, dynamic> json) =>
    GitHubQueryParams(
      query: json['q'] as String,
      page: (json['page'] as num?)?.toInt() ?? 1,
      perPage: (json['perPage'] as num?)?.toInt() ?? 100,
    );

Map<String, dynamic> _$GitHubQueryParamsToJson(GitHubQueryParams instance) =>
    <String, dynamic>{
      'page': instance.page,
      'perPage': instance.perPage,
      'q': instance.query,
    };
