import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/domain/usecases/failures.dart';
import '../../../../core/domain/usecases/usecases.dart';
import '../../../../injection_container.dart';
import '../repositories/liked_user_repository.dart';

class RemoveLikedUserParams extends Equatable {
  final String username;
  const RemoveLikedUserParams(this.username);

  @override
  List<Object?> get props => [username];
}

class RemoveLikeUserUseCase implements UseCase<void, RemoveLikedUserParams> {
  @override
  Future<Either<Failure, void>> call(RemoveLikedUserParams params) async {
    final repo = sl<LikedUserRepository>();
    return repo.removeLikedUser(params.username);
  }
}
