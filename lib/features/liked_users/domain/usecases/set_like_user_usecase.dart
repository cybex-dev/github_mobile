import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:github_mobile/features/search/domain/entities/user_search_model/user_search_model.dart';

import '../../../../core/domain/usecases/failures.dart';
import '../../../../core/domain/usecases/usecases.dart';
import '../../../../injection_container.dart';
import '../repositories/liked_user_repository.dart';

class SetLikedUserParams extends Equatable {
  final UserSearchModel user;
  const SetLikedUserParams(this.user);

  @override
  List<Object?> get props => [user];
}

class SetLikedUserUseCase implements UseCase<void, SetLikedUserParams> {
  @override
  Future<Either<Failure, void>> call(SetLikedUserParams params) async {
    final repo = sl<LikedUserRepository>();
    return repo.addLikedUser(params.user);
  }
}
