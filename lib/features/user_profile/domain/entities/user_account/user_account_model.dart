import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../core/enums/profile_type.dart';

part 'user_account_model.freezed.dart';
part 'user_account_model.g.dart';

@freezed
sealed class UserAccountModel with _$UserAccountModel {
  const UserAccountModel._();

  factory UserAccountModel({
    @JsonKey(name: 'login') required String username,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
    @JsonKey(name: 'type') required ProfileType type,
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'bio') String? bio,
    @JsonKey(name: 'followers') required int followers,
    @JsonKey(name: 'following') required int following,
    @JsonKey(name: 'public_gists') required int publicGists,
    @JsonKey(name: 'public_repos') required int publicRepos,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _UserAccountModel;

  factory UserAccountModel.fromJson(Map<String, dynamic> json) =>
      _$UserAccountModelFromJson(json);
}
