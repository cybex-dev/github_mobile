import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:github_mobile/features/liked_users/domain/usecases/get_liked_users_usecase.dart';
import 'package:github_mobile/features/search/domain/entities/user_search_model/user_search_model.dart';

import '../../../../../core/domain/usecases/failures.dart';
import '../../../../../injection_container.dart';
import '../../../domain/usecases/search_usecase.dart';

part 'search_profiles_state.dart';

part 'search_profiles_cubit.freezed.dart';

class SearchProfilesCubit extends Cubit<SearchProfilesState> {
  final pageCount = 10;

  SearchProfilesCubit()
    : super(
        const SearchProfilesState.withResults(query: "", profiles: [], totalCount: 0),
      );

  //MARK: - Event handlers
  void search(String query) async {
    final isSearching = state.maybeWhen(
      searching: (_, __, ___, ____) => true,
      orElse: () => false,
    );
    if (isSearching) {
      // If already searching, do not initiate another search
      return;
    }

    // If we have previous search results, we keep then while searching
    final currentResults = state.maybeWhen(
      withResults: (_, profiles, __) => profiles,
      orElse: () => <UserSearchModel>[],
    );
    final currentTotal = state.maybeWhen(
      withResults: (_, __, total) => total,
      orElse: () => 0,
    );
    emit(SearchProfilesState.searching(query: query, profiles: currentResults, totalCount: currentTotal, loadingMore: false));

    final usecase = sl<SearchUseCase>();
    final result = await usecase(SearchParams(query: query, perPage: pageCount));

    result.fold(
      (failure) => emit(SearchProfilesState.withError(failure: failure)),
      (model) => emit(SearchProfilesState.withResults(query: query, profiles: model.items, totalCount: model.totalCount)),
    );
  }

  void loadMore() {
    final isSearching = state.maybeWhen(
      searching: (_, __, ___, ____) => true,
      orElse: () => false,
    );
    if (isSearching) {
      // If not currently searching, do not load more
      return;
    }

    final currentQuery = state.maybeWhen(
      searching: (query, _, __, ___) => query,
      withResults: (query, _, __) => query,
      orElse: () => "",
    );

    final currentResults = state.maybeWhen(
      searching: (_, profiles, __, ___) => profiles,
      withResults: (_, profiles, __) => profiles,
      orElse: () => <UserSearchModel>[],
    );

    final currentTotal = state.maybeWhen(
      searching: (_, __, total, ___) => total,
      withResults: (_, __, total) => total,
      orElse: () => 0,
    );
    emit(SearchProfilesState.searching(query: currentQuery, profiles: currentResults, totalCount: currentTotal, loadingMore: true));

    final nextPage = state.maybeWhen(
      searching: (_, profiles, __, ___) => ((profiles ?? []).length ~/ pageCount) + 1,
      withResults: (_, profiles, ___) => (profiles.length ~/ pageCount) + 1,
      orElse: () => 1,
    );

    // Load more results with the same query
    final usecase = sl<SearchUseCase>();
    usecase(SearchParams(query: currentQuery, perPage: pageCount, page: nextPage)).then((result) {
      result.fold(
        (failure) => emit(SearchProfilesState.withError(failure: failure)),
        (model) {
          final newProfiles = [...?currentResults, ...model.items];
          emit(SearchProfilesState.withResults(query: currentQuery, profiles: newProfiles, totalCount: model.totalCount));
        },
      );
    });
  }

  void clear() {
    emit(const SearchProfilesState.withResults(query: "", profiles: [], totalCount: 0));
  }
}
