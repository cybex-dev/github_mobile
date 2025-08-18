part of 'dashboard_cubit.dart';

@freezed
class DashboardState with _$DashboardState {
  const factory DashboardState.loading() = _Loading;
  const factory DashboardState.loaded({required String query, required List<UserSearchModel> searchResults, required int totalResults, required List<UserSearchModel> likedUsers}) = _Loaded;
  const factory DashboardState.searching({required String query, required List<UserSearchModel> searchResults, required int totalResults, required bool loadingMore, required List<UserSearchModel> likedUsers}) = _Searching;
  const factory DashboardState.error(Failure failure) = _Error;
}
