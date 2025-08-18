// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'repository_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RepositoryModel _$RepositoryModelFromJson(Map<String, dynamic> json) =>
    _RepositoryModel(
      name: json['name'] as String,
      description: json['description'] as String?,
      htmlUrl: json['html_url'] as String,
      language: json['language'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      stargazersCount: (json['stargazers_count'] as num).toInt(),
      forksCount: (json['forks_count'] as num).toInt(),
      watchers: (json['watchers'] as num).toInt(),
    );

Map<String, dynamic> _$RepositoryModelToJson(_RepositoryModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'html_url': instance.htmlUrl,
      'language': instance.language,
      'created_at': instance.createdAt.toIso8601String(),
      'stargazers_count': instance.stargazersCount,
      'forks_count': instance.forksCount,
      'watchers': instance.watchers,
    };
