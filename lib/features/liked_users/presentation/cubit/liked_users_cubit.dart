import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:github_mobile/features/liked_users/domain/usecases/remove_like_user_usecase.dart';
import 'package:github_mobile/features/liked_users/domain/usecases/set_like_user_usecase.dart';
import 'package:github_mobile/features/search/domain/entities/user_search_model/user_search_model.dart';

import '../../../../injection_container.dart';
import '../../../user_profile/domain/entities/gh_profile/gh_profile.dart';
import '../../domain/usecases/get_liked_users_usecase.dart';

part 'liked_users_state.dart';

part 'liked_users_cubit.freezed.dart';

class LikedUsersCubit extends Cubit<LikedUsersState> {
  LikedUsersCubit() : super(const LikedUsersState.loading());

  void fetchData() async {
    final usecase = sl<GetLikedUsersUseCase>();
    final result = await usecase(const GetLikedUsersParams());
    result.fold(
      (failure) => emit(LikedUsersState.error(failure)),
      (users) => emit(LikedUsersState.loaded(users)),
    );
  }

  Future<void> likeUser({required GHProfile profile, required Function() onSuccess}) async {
    final userSearchModel = UserSearchModel(
      username: profile.username,
      avatarUrl: profile.avatarUrl ?? "",
      type: profile.type,
    );
    final usecase = sl<SetLikedUserUseCase>();
    final result = await usecase(SetLikedUserParams(userSearchModel));

    result.fold(
      (failure) => emit(LikedUsersState.error(failure)),
      (_) {
        onSuccess();
        fetchData();
      },
    );
  }

  void unlikeUser({required String username, required Function() onSuccess}) async {
    final usecase = sl<RemoveLikeUserUseCase>();
    final result = await usecase(RemoveLikedUserParams(username));
    result.fold(
      (failure) => emit(LikedUsersState.error(failure)),
      (_) {
        onSuccess();
        fetchData();
      },
    );
  }
}
