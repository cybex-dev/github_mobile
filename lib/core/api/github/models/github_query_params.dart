import 'package:json_annotation/json_annotation.dart';

import 'github_api_params.dart';

part 'github_query_params.g.dart';

@JsonSerializable()
class GitHubQueryParams extends GitHubApiParams {
  @JsonKey(name: 'q') final String query;

  const GitHubQueryParams({
    required this.query,
    super.page,
    super.perPage,
  });

  @override
  Map<String, dynamic> toJson() => _$GitHubQueryParamsToJson(this);
}