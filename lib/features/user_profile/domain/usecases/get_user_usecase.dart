import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/domain/usecases/failures.dart';
import '../../../../core/domain/usecases/usecases.dart';
import '../../../../injection_container.dart';
import '../entities/user_account/user_account_model.dart';
import '../repositories/user_repository.dart';

class GetUserParams extends Equatable {
  final String username;

  const GetUserParams({required this.username});

  @override
  List<Object?> get props => [username];
}

class GetUserUseCase implements UseCase<UserAccountModel, GetUserParams> {
  @override
  Future<Either<Failure, UserAccountModel>> call(GetUserParams params) async {
    if (params.username.isEmpty) {
      return const Left(
        GeneralFailure(message: 'Username cannot be empty'),
      );
    }

    // Add query length validation, GitHub API has a limit of 2506 characters for search queries
    // Reference: https://docs.github.com/en/rest/search/search?apiVersion=2022-11-28#limitations-on-query-length
    if (params.username.length > 250) {
      return const Left(GeneralFailure(message: 'Username is too long'));
    }

    final repo = sl<UserRepository>();
    return repo.getUser(params.username);
  }
}
