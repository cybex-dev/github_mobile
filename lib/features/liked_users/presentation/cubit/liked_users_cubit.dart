import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/domain/usecases/failures.dart';
import '../../../../injection_container.dart';
import '../../../search/domain/entities/user_search_model/user_search_model.dart';
import '../../../user_profile/domain/entities/user_account/user_account_model.dart';
import '../../domain/usecases/get_liked_users_usecase.dart';
import '../../domain/usecases/remove_like_user_usecase.dart';
import '../../domain/usecases/set_like_user_usecase.dart';

part 'liked_users_cubit.freezed.dart';
part 'liked_users_state.dart';

class LikedUsersCubit extends Cubit<LikedUsersState> {
  LikedUsersCubit() : super(const LikedUsersState.loading());

  void fetchData() async {
    final usecase = sl<GetLikedUsersUseCase>();
    final result = await usecase(const GetLikedUsersParams());
    result.fold(
      (failure) => emit(LikedUsersState.error(failure)),
      (users) {
        print("Fetched liked users: ${users.length}: ${users.map((e) => e.username).join(", ")}");
        emit(LikedUsersState.loaded(users));
      },
    );
  }

  Future<void> likeUser({required UserAccountModel profile, required Function() onSuccess}) async {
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
