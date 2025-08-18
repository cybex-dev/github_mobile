import 'package:json_annotation/json_annotation.dart';

part 'github_api_params.g.dart';

@JsonSerializable()
class GitHubApiParams {
  final int page;
  final int perPage;

  const GitHubApiParams({
    this.page = 1,
    this.perPage = 100,
  });

  Map<String, dynamic> toJson() => _$GitHubApiParamsToJson(this);
}