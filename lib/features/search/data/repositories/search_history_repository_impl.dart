import 'package:dartz/dartz.dart';

import '../../../../core/domain/usecases/failures.dart';
import '../../../../injection_container.dart';
import '../../domain/entities/user_search_model_response/user_search_model_response.dart';
import '../../domain/repositories/search_history_repository.dart';
import '../datasources/search_history_local_datasource.dart';
import '../datasources/search_remote_datasource.dart';

class SearchHistoryRepositoryImpl implements SearchHistoryRepository {
  @override
  Future<Either<Failure, List<String>>> getSearches() async {
    final datasource = sl<SearchHistoryLocalDataSource>();

    try {
      final response = await datasource.getSearchHistory();
      return Right(response.body!);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> saveSearch({required String query}) async {
    final datasource = sl<SearchHistoryLocalDataSource>();

    try {
      final response = await datasource.saveSearchQuery(query);
      return Right(response.body!);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> removeSearch({required String query}) async {
    final datasource = sl<SearchHistoryLocalDataSource>();

    try {
      final response = await datasource.removeSearchQuery(query);
      return Right(response.body!);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
