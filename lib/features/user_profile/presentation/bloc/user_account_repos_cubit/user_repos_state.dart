part of 'user_repos_cubit.dart';

@freezed
class UserReposState with _$UserReposState {
  const factory UserReposState.loading(List<RepositoryModel> repos, bool loadingMore) = _Loading;
  const factory UserReposState.loaded(List<RepositoryModel> repos, bool hasMore) = _Loaded;
  const factory UserReposState.error(Failure failure) = _Error;
}
