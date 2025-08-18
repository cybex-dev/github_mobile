import 'package:dartz/dartz.dart';

import '../../../../core/domain/usecases/failures.dart';
import '../entities/user_search_model_response/user_search_model_response.dart';

abstract class SearchHistoryRepository {
  Future<Either<Failure, bool>> saveSearch({required String query});
  Future<Either<Failure, bool>> removeSearch({required String query});
  Future<Either<Failure, List<String>>> getSearches();
}
