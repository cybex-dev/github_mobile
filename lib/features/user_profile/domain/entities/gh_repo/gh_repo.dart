import 'package:freezed_annotation/freezed_annotation.dart';

part 'gh_repo.freezed.dart';
part 'gh_repo.g.dart';

@freezed
sealed class GHRepo with _$GHRepo {
  const GHRepo._();

  factory GHRepo({
    @JsonKey(name: 'name') required String name,
    @JsonKey(name: 'description') String? description,
    @JsonKey(name: 'html_url') required String htmlUrl,
    @JsonKey(name: 'language') String? language,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'stargazers_count') required int stargazersCount,
    @JsonKey(name: 'forks_count') required int forksCount,
    @JsonKey(name: 'watchers') required int watchers,
  }) = _GHRepo;

  factory GHRepo.fromJson(Map<String, dynamic> json) =>
      _$GHRepoFromJson(json);
}
