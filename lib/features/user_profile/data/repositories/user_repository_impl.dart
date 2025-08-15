import 'package:dartz/dartz.dart';

import '../../../../core/domain/usecases/failures.dart';
import '../../../../injection_container.dart';
import '../../domain/entities/gh_profile/gh_profile.dart';
import '../../domain/repositories/user_repository.dart';
import '../datasources/user_remote_datasource.dart';

class UserRepositoryImpl implements UserRepository {
  @override
  Future<Either<Failure, GHProfile>> getUser(String username) async {
    final datasource = sl<UserRemoteDataSource>();

    try {
      final response = await datasource.getUser(username);
      return Right(response.body!);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
