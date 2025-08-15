import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:github_mobile/features/search/domain/entities/github_profile.dart';

import '../../../../../core/domain/usecases/failures.dart';
import '../../../../../injection_container.dart';
import '../../../domain/usecases/search_usecase.dart';

part 'search_profiles_state.dart';
part 'search_profiles_cubit.freezed.dart';

class SearchProfilesCubit extends Cubit<SearchProfilesState> {
  SearchProfilesCubit()
    : super(const SearchProfilesState.withResults(profiles: []));

  //MARK: - Event handlers
  void search(String query) async {
    final isSearching = state.maybeWhen(
      searching: (_) => true,
      orElse: () => false,
    );
    if (isSearching) {
      // If already searching, do not initiate another search
      return;
    }

    // If the query is empty, emit an empty results state
    if (query.isEmpty) {
      emit(const SearchProfilesState.withResults(profiles: []));
      return;
    }

    // If we have previous search results, we keep then while searching
    final currentResults = state.maybeWhen(
      withResults: (profiles) => profiles,
      orElse: () => <GitHubProfile>[],
    );
    emit(SearchProfilesState.searching(profiles: currentResults));

    final usecase = sl<SearchUseCase>();
    final result = await usecase(SearchParams(query: query));

    result.fold(
      (failure) => emit(SearchProfilesState.withError(failure: failure)),
      (profiles) => emit(SearchProfilesState.withResults(profiles: profiles)),
    );
  }
}
