part of 'liked_users_cubit.dart';

@freezed
class LikedUsersState with _$LikedUsersState {
  const factory LikedUsersState.loading() = _Loading;
  const factory LikedUsersState.loaded(List<UserSearchModel> users) = _Loaded;
  const factory LikedUsersState.error(Failure failure) = _Failure;
}
