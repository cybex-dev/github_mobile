import 'package:dartz/dartz.dart';

import '../../../../core/domain/usecases/failures.dart';
import '../../../../core/entities/gh_user_search_model.dart';

abstract class ProfilesRepository {
  Future<Either<Failure, GHUserSearchModel>> searchProfiles({required String query, int? perPage, int? page});
}
