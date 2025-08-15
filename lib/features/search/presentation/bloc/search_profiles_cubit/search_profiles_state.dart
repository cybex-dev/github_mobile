part of 'search_profiles_cubit.dart';

@freezed
class SearchProfilesState with _$SearchProfilesState {
  const factory SearchProfilesState.searching({List<GitHubProfile>? profiles}) =
      _Searching;
  const factory SearchProfilesState.withResults({
    required List<GitHubProfile> profiles,
  }) = _WithResults;
  const factory SearchProfilesState.withError({required Failure failure}) =
      _WithError;
}
