import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../core/domain/usecases/failures.dart';
import '../../../../../injection_container.dart';
import '../../../domain/entities/user_search_model/user_search_model.dart';
import '../../../domain/usecases/search_usecase.dart';

part 'search_profiles_cubit.freezed.dart';

part 'search_profiles_state.dart';

class SearchProfilesCubit extends Cubit<SearchProfilesState> {
  final pageCount = 10;

  SearchProfilesCubit()
    : super(
        const SearchProfilesState.withResults(query: "", searchResults: [], totalCount: 0),
      );

  //MARK: - Event handlers
  void search(String query) async {
    if (state is _Searching) {
      // If already searching, do not initiate another search
      return;
    }
    emit(SearchProfilesState.searching(query: query, currentResults: [], totalCount: 0));

    final searchUsersUsecase = sl<SearchUseCase>();
    final result = await searchUsersUsecase(SearchParams(query: query, perPage: pageCount));

    result.fold(
      (failure) => emit(SearchProfilesState.withError(failure: failure)),
      (model) => emit(SearchProfilesState.withResults(query: query, searchResults: model.items, totalCount: model.totalCount)),
    );
  }

  void loadMore() async {
    if (state is _Searching) {
      // If already searching, do not initiate another search
      return;
    }
    state.when(
      searching: (query, items, count, ___) {
        emit(SearchProfilesState.searching(query: query, currentResults: items, totalCount: count, loadingMore: true));
      },
      withResults: (query, items, count) {
        emit(SearchProfilesState.searching(query: query, currentResults: items, totalCount: count, loadingMore: true));
      },
      withError: (_) {
        emit(SearchProfilesState.searching(query: "", currentResults: [], totalCount: 0, loadingMore: true));
      },
    );

    final currentQuery = state.maybeWhen(
      searching: (query, _, __, ___) => query,
      withResults: (query, _, __) => query,
      orElse: () => "",
    );
    final currentResults = state.maybeWhen(
      searching: (_, items, __, ___) => items ?? <UserSearchModel>[],
      withResults: (_, items, __) => items,
      orElse: () => <UserSearchModel>[],
    );

    final currentPage = (currentResults.length / pageCount).ceil();

    // Load more results with the same query
    final usecase = sl<SearchUseCase>();
    final result = await usecase(SearchParams(query: currentQuery, perPage: pageCount, page: currentPage + 1));
    result.fold(
      (failure) => emit(SearchProfilesState.withError(failure: failure)),
      (model) {
        final merged = [...currentResults, ...model.items];
        emit(
          SearchProfilesState.withResults(query: currentQuery, searchResults: merged, totalCount: model.totalCount),
        );
      },
    );
  }

  void clear() async {
    emit(SearchProfilesState.withResults(query: "", searchResults: [], totalCount: 0));
  }
}
