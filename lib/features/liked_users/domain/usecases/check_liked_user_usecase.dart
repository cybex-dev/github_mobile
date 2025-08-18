import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/domain/usecases/failures.dart';
import '../../../../core/domain/usecases/usecases.dart';
import '../../../../injection_container.dart';
import '../repositories/liked_user_repository.dart';

class CheckLikedUserParams extends Equatable {
  final String username;
  const CheckLikedUserParams(this.username);

  @override
  List<Object?> get props => [username];
}

class CheckLikedUserUseCase implements UseCase<bool, CheckLikedUserParams> {
  @override
  Future<Either<Failure, bool>> call(CheckLikedUserParams params) async {
    final repo = sl<LikedUserRepository>();
    return repo.isLikedUser(params.username);
  }
}
