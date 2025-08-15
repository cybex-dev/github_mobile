import 'package:freezed_annotation/freezed_annotation.dart';

import '../user_search_model/user_search_model.dart';

part 'user_search_model_response.freezed.dart';
part 'user_search_model_response.g.dart';

@freezed
sealed class UserSearchModelResponse with _$UserSearchModelResponse {
  const UserSearchModelResponse._();

  factory UserSearchModelResponse({
    @JsonKey(name: 'total_count') required int totalCount,
    @JsonKey(name: 'items') required List<UserSearchModel> items,
  }) = _GHUserSearchModel;

  factory UserSearchModelResponse.fromJson(Map<String, dynamic> json) =>
      _$UserSearchModelResponseFromJson(json);
}