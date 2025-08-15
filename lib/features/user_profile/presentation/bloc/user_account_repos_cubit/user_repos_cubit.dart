import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:github_mobile/features/user_profile/domain/usecases/get_repos_usecase.dart';

import '../../../../../core/domain/usecases/failures.dart';
import '../../../../../injection_container.dart';
import '../../../domain/entities/gh_repo/gh_repo.dart';

part 'user_repos_state.dart';

part 'user_repos_cubit.freezed.dart';

class UserReposCubit extends Cubit<UserReposState> {
  final String _username;
  final int pageCount = 10;

  UserReposCubit(String username) : _username = username, super(const UserReposState.loading([], false));

  void fetchData() async {
    final currentRepos =
        state.whenOrNull(
          loaded: (repos, _) => repos,
        ) ??
        <GHRepo>[];

    final currentPage =
        state.whenOrNull(
          loaded: (repos, _) => repos.length ~/ pageCount + 1,
        ) ??
            1;

    emit(UserReposState.loading(currentRepos, false));
    final usecase = sl<GetReposUseCase>();

    final userOrFailure = await usecase(
      GetReposParams(username: _username, perPage: pageCount, page: currentPage),
    );
    userOrFailure.fold(
      (failure) => emit(UserReposState.error(failure)),
      (repos) {
        final hasMore = repos.length >= pageCount;
        final updatedRepos = [...currentRepos, ...repos];
        emit(UserReposState.loaded(updatedRepos, hasMore));
      },
    );
  }
}
