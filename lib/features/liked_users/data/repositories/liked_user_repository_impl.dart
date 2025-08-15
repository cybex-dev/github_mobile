import 'package:dartz/dartz.dart';

import '../../../../core/domain/usecases/failures.dart';
import '../../../../injection_container.dart';
import '../../../search/domain/entities/user_search_model/user_search_model.dart';
import '../../domain/repositories/liked_user_repository.dart';
import '../datasources/local_database_datasource.dart';

class LikedUserRepositoryImpl implements LikedUserRepository {
  @override
  Future<Either<Failure, List<UserSearchModel>>> getLikedUsers() async {
    final datasource = sl<LocalDatabaseDataSource>();

    try {
      final response = await datasource.getLikedUsers();
      return Right(response.body ?? []);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> addLikedUser(UserSearchModel model) async {
    final datasource = sl<LocalDatabaseDataSource>();

    try {
      final response = await datasource.addLikedUser(model);
      return Right(response.body ?? false);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> removeLikedUser(String username) async {
    final datasource = sl<LocalDatabaseDataSource>();

    try {
      final response = await datasource.removeLikedUser(username);
      return Right(response.body ?? false);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> isLikedUser(String username) async {
    final datasource = sl<LocalDatabaseDataSource>();

    try {
      final response = await datasource.isLiked(username);
      return Right(response.body ?? false);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
