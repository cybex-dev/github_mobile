import 'package:freezed_annotation/freezed_annotation.dart';

part 'repository_model.freezed.dart';
part 'repository_model.g.dart';

@freezed
sealed class RepositoryModel with _$RepositoryModel {
  const RepositoryModel._();

  factory RepositoryModel({
    @JsonKey(name: 'name') required String name,
    @JsonKey(name: 'description') String? description,
    @JsonKey(name: 'html_url') required String htmlUrl,
    @JsonKey(name: 'language') String? language,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'stargazers_count') required int stargazersCount,
    @JsonKey(name: 'forks_count') required int forksCount,
    @JsonKey(name: 'watchers') required int watchers,
  }) = _RepositoryModel;

  factory RepositoryModel.fromJson(Map<String, dynamic> json) =>
      _$RepositoryModelFromJson(json);
}
