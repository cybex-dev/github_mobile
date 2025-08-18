part of 'search_profiles_cubit.dart';

@freezed
class SearchProfilesState with _$SearchProfilesState {
  const factory SearchProfilesState.searching({
    required String query,
    List<UserSearchModel>? currentResults,
    int? totalCount,
    @Default(false) bool loadingMore,
  }) = _Searching;

  const factory SearchProfilesState.withResults({
    required String query,
    required List<UserSearchModel> searchResults,
    required int totalCount,
  }) = _WithResults;

  const factory SearchProfilesState.withError({required Failure failure}) = _WithError;
}
