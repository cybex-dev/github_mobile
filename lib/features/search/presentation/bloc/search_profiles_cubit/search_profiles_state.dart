part of 'search_profiles_cubit.dart';

@freezed
class SearchProfilesState with _$SearchProfilesState {
  const factory SearchProfilesState.searching({required String query, List<UserSearchModel>? profiles, int? totalCount, required bool loadingMore}) = _Searching;

  const factory SearchProfilesState.withResults({
    required String query,
    required List<UserSearchModel> profiles,
    required int totalCount,
  }) = _WithResults;

  const factory SearchProfilesState.withError({required Failure failure}) = _WithError;
}
