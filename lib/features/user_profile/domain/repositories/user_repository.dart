import 'package:dartz/dartz.dart';
import 'package:github_mobile/features/user_profile/domain/entities/repository/repository_model.dart';

import '../../../../core/domain/usecases/failures.dart';
import '../entities/user_account/user_account_model.dart';

abstract class UserRepository {
  Future<Either<Failure, UserAccountModel>> getUser(String username);
  Future<Either<Failure, List<RepositoryModel>>> getRepositories(String username, {required int perPage, required int page});
}