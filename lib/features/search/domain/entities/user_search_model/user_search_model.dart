import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../core/enums/profile_type.dart';

part 'user_search_model.freezed.dart';
part 'user_search_model.g.dart';

@freezed
sealed class UserSearchModel with _$UserSearchModel {
  const UserSearchModel._();

  factory UserSearchModel({
    @JsonKey(name: 'login') required String username,
    @JsonKey(name: 'avatar_url') required String avatarUrl,
    @JsonKey(name: 'type') required ProfileType type,
  }) = _UserSearchModel;

  factory UserSearchModel.fromJson(Map<String, dynamic> json) =>
      _$UserSearchModelFromJson(json);
}
