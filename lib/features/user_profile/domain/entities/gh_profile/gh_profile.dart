import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../core/enums/profile_type.dart';

part 'gh_profile.freezed.dart';
part 'gh_profile.g.dart';

@freezed
sealed class GHProfile with _$GHProfile {
  const GHProfile._();

  factory GHProfile({
    @JsonKey(name: 'login') required String username,
    @JsonKey(name: 'avatar_url') required String avatarUrl,
    @JsonKey(name: 'type') required ProfileType type,
    @JsonKey(name: 'name') required String name,
    @JsonKey(name: 'bio') required String bio,
    @JsonKey(name: 'followers') required int followers,
    @JsonKey(name: 'following') required int following,
    @JsonKey(name: 'public_gists') required int publicGists,
    @JsonKey(name: 'public_repos') required int publicRepos,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _GHProfile;

  factory GHProfile.fromJson(Map<String, dynamic> json) =>
      _$GHProfileFromJson(json);
}
