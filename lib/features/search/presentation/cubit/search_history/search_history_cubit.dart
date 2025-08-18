import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:github_mobile/core/domain/usecases/usecases.dart';
import 'package:github_mobile/features/search/domain/usecases/get_searches_usecase.dart';
import 'package:github_mobile/features/search/domain/usecases/save_search_usecase.dart';

import '../../../../../core/domain/usecases/failures.dart';
import '../../../../../injection_container.dart';
import '../../../domain/usecases/remove_search_usecase.dart';

part 'search_history_state.dart';

part 'search_history_cubit.freezed.dart';

class SearchHistoryCubit extends Cubit<SearchHistoryState> {
  SearchHistoryCubit() : super(const SearchHistoryState.loading());

  void fetchData() async {
    emit(const SearchHistoryState.loading());
    final usecase = sl<GetSearchesUseCase>();
    final results = await usecase(NoParams());
    results.fold(
      (failure) => emit(SearchHistoryState.error(failure)),
      (history) => emit(SearchHistoryState.loaded(history)),
    );
  }

  void saveSearch(String query) async {
    if (state is _Loading) {
      return;
    }

    if (state is _Loaded) {
      final currentHistory = (state as _Loaded).history;
      if (currentHistory.contains(query)) {
        // If the query already exists in history, do not save it again
        return;
      }
    }

    final usecase = sl<SaveSearchUseCase>();
    final result = await usecase(SaveSearchParams(searchQuery: query));
    result.fold(
      (failure) => emit(SearchHistoryState.error(failure)),
      (success) {
        if (success) {
          fetchData(); // Refresh the search history after saving
        }
      },
    );
  }

  void removeSearch(String query, {Function()? onSuccess, Function(Failure)? onFailure}) async {
    if (state is _Loading) {
      return;
    }

    if (state is _Loaded) {
      final currentHistory = (state as _Loaded).history;
      if (!currentHistory.contains(query)) {
        // If the query already exists in history, do not save it again
        return;
      }
    }

    final usecase = sl<RemoveSearchUseCase>();
    final result = await usecase(RemoveSearchParams(searchQuery: query));
    result.fold(
      (failure) => onFailure?.call(failure),
      (success) {
        if (success) {
          onSuccess?.call();
          fetchData(); // Refresh the search history after saving
        } else {
          onFailure?.call(
            GeneralFailure(message: 'Failed to remove search query'),
          );
        }
      },
    );
  }
}
