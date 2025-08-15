import 'package:dartz/dartz.dart';

import '../../../../core/domain/usecases/failures.dart';
import '../../../search/domain/entities/user_search_model/user_search_model.dart';

abstract class LikedUserRepository {
  Future<Either<Failure, List<UserSearchModel>>> getLikedUsers();
  Future<Either<Failure, bool>> removeLikedUser(String username);
  Future<Either<Failure, bool>> addLikedUser(UserSearchModel model);
  Future<Either<Failure, bool>> isLikedUser(String username);
}