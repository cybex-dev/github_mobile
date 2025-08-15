// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_search_model_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GHUserSearchModel _$GHUserSearchModelFromJson(Map<String, dynamic> json) =>
    _GHUserSearchModel(
      totalCount: (json['total_count'] as num).toInt(),
      items: (json['items'] as List<dynamic>)
          .map((e) => UserSearchModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GHUserSearchModelToJson(_GHUserSearchModel instance) =>
    <String, dynamic>{
      'total_count': instance.totalCount,
      'items': instance.items,
    };
