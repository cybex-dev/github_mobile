part of 'user_account_cubit.dart';

@freezed
class UserAccountState with _$UserAccountState {
  const factory UserAccountState.loading() = _Loading;
  const factory UserAccountState.loaded(UserAccountModel profile) = _Loaded;
  const factory UserAccountState.error(Failure failure) = _Error;
}
