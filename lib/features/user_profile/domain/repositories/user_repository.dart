import 'package:dartz/dartz.dart';

import '../../../../core/domain/usecases/failures.dart';
import '../entities/gh_profile/gh_profile.dart';

abstract class UserRepository {
  Future<Either<Failure, GHProfile>> getUser(String username);
}