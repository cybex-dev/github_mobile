import 'package:freezed_annotation/freezed_annotation.dart';

import 'profile_type.dart';

part 'github_profile.freezed.dart';
part 'github_profile.g.dart';

@freezed
sealed class GitHubProfile with _$GitHubProfile {
  const GitHubProfile._();

  factory GitHubProfile({
    @JsonKey(name: 'login') required String username,
    @JsonKey(name: 'avatar_url') required String avatarUrl,
    @JsonKey(name: 'type') required ProfileType type,
  }) = _GitHubProfile;

  factory GitHubProfile.fromJson(Map<String, dynamic> json) =>
      _$GitHubProfileFromJson(json);
}
