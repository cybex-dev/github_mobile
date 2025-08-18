import 'package:dartz/dartz.dart';

import '../../../../core/domain/usecases/failures.dart';
import '../../../../injection_container.dart';
import '../../domain/entities/repository/repository_model.dart';
import '../../domain/entities/user_account/user_account_model.dart';
import '../../domain/repositories/user_repository.dart';
import '../datasources/user_remote_datasource.dart';

class UserRepositoryImpl implements UserRepository {
  @override
  Future<Either<Failure, UserAccountModel>> getUser(String username) async {
    final datasource = sl<UserRemoteDataSource>();

    try {
      final response = await datasource.getUser(username);
      return Right(response.body!);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<RepositoryModel>>> getRepositories(String username, {required int perPage, required int page}) async {
    final datasource = sl<UserRemoteDataSource>();

    try {
      final response = await datasource.getRepositories(username, page: page, perPage: perPage);
      return Right(response.body!);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
