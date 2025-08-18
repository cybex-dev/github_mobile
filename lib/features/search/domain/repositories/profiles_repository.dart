import 'package:dartz/dartz.dart';

import '../../../../core/domain/usecases/failures.dart';
import '../entities/user_search_model_response/user_search_model_response.dart';

abstract class SearchRepository {
  Future<Either<Failure, UserSearchModelResponse>> searchProfiles({required String query, required int perPage, required int page});
}
