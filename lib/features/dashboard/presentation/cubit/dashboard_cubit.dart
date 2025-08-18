import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:github_mobile/core/utils/stream_utils/stream_utils.dart';
import 'package:github_mobile/features/search/domain/entities/user_search_model/user_search_model.dart';

import '../../../../core/domain/usecases/failures.dart';
import '../../../liked_users/presentation/cubit/liked_users_cubit.dart';
import '../../../search/presentation/cubit/search_profiles/search_profiles_cubit.dart';

part 'dashboard_cubit.freezed.dart';

part 'dashboard_state.dart';

class DashboardCubit extends Cubit<DashboardState> {
  final SearchProfilesCubit searchProfilesCubit;
  final LikedUsersCubit likedUsersCubit;

  late StreamSubscription<SearchProfilesState> _searchProfilesSubscription;
  late StreamSubscription<LikedUsersState> _likedUsersSubscription;

  DashboardCubit({
    required this.searchProfilesCubit,
    required this.likedUsersCubit,
  }) : super(const DashboardState.loading());

  void fetchData() {
    _searchProfilesSubscription = searchProfilesCubit.stream.startWith(searchProfilesCubit.state).listen((state) {
      state.when(
        withResults: (query, profiles, totalCount) {
          final likedUsers = this.state.whenOrNull(
            searching: (_, __, ___, ____, likedUsers) => likedUsers,
            loaded: (_, __, ___, likedUsers) => likedUsers,
          );
          emit(
            DashboardState.loaded(
              query: query,
              searchResults: profiles,
              totalResults: totalCount,
              likedUsers: likedUsers ?? [],
            ),
          );
        },
        searching: (query, profiles, totalCount, loadingMore) {
          final likedUsers = this.state.whenOrNull(
            searching: (_, __, ___, ____, likedUsers) => likedUsers,
            loaded: (_, __, ___, likedUsers) => likedUsers,
          );
          emit(
            DashboardState.searching(
              query: query,
              searchResults: profiles ?? [],
              totalResults: totalCount ?? 0,
              loadingMore: loadingMore,
              likedUsers: likedUsers ?? [],
            ),
          );
        },
        withError: (failure) {
          emit(DashboardState.error(failure));
        },
      );
    });

    _likedUsersSubscription = likedUsersCubit.stream.startWith(likedUsersCubit.state).listen((state) {
      state.maybeWhen(
        loaded: (likedUsers) {
          this.state.when(
            loading: () {
              emit(DashboardState.loaded(query: "", searchResults: [], totalResults: 0, likedUsers: likedUsers));
            },
            loaded: (query, searchResults, totalResults, _) {
              final loaded = this.state as _Loaded;
              emit(
                loaded.copyWith(
                  likedUsers: likedUsers,
                ),
              );
            },
            searching: (query, searchResults, totalResults, loadingMore, _) {
              final searching = this.state as _Searching;
              emit(
                searching.copyWith(
                  likedUsers: likedUsers,
                ),
              );
            },
            error: (failure) {
              emit(DashboardState.error(failure));
            },
          );
        },
        error: (failure) {
          emit(DashboardState.error(failure));
        },
        orElse: () {},
      );
    });
  }

  void searchProfiles(String query) {
    searchProfilesCubit.search(query);
  }

  void clearSearch() {
    searchProfilesCubit.clear();
  }

  @override
  Future<void> close() {
    _searchProfilesSubscription.cancel();
    _likedUsersSubscription.cancel();
    return super.close();
  }
}
