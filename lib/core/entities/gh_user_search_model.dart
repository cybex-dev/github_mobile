import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:github_mobile/features/search/domain/entities/github_profile.dart';

part 'gh_user_search_model.freezed.dart';
part 'gh_user_search_model.g.dart';

@freezed
sealed class GHUserSearchModel with _$GHUserSearchModel {
  const GHUserSearchModel._();

  factory GHUserSearchModel({
    @JsonKey(name: 'total_count') required int totalCount,
    @JsonKey(name: 'items') required List<GitHubProfile> items,
  }) = _GHUserSearchModel;

  factory GHUserSearchModel.fromJson(Map<String, dynamic> json) =>
      _$GHUserSearchModelFromJson(json);
}