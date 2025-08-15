import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:github_mobile/features/liked_users/domain/usecases/check_liked_user_usecase.dart';

import '../../../../../core/domain/usecases/failures.dart';
import '../../../../../injection_container.dart';
import '../../../domain/entities/gh_profile/gh_profile.dart';
import '../../../domain/usecases/get_user_usecase.dart';

part 'user_account_state.dart';

part 'user_account_cubit.freezed.dart';

class UserAccountCubit extends Cubit<UserAccountState> {
  final String _username;

  UserAccountCubit(String username) : _username = username, super(const UserAccountState.loading());

  void fetchData() async {
    emit(const UserAccountState.loading());
    final usecase = sl<GetUserUseCase>();
    final userOrFailure = await usecase(
      GetUserParams(username: _username),
    );

    userOrFailure.fold(
      (failure) => emit(UserAccountState.error(failure)),
      (ghProfile) => emit(UserAccountState.loaded(ghProfile)),
    );
  }
}
