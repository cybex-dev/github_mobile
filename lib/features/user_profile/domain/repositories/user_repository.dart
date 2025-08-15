import 'package:dartz/dartz.dart';

import '../../../../core/domain/usecases/failures.dart';
import '../entities/gh_profile/gh_profile.dart';
import '../entities/gh_repo/gh_repo.dart';

abstract class UserRepository {
  Future<Either<Failure, GHProfile>> getUser(String username);
  Future<Either<Failure, List<GHRepo>>> getRepositories(String username, {int? perPage, int? page});
}