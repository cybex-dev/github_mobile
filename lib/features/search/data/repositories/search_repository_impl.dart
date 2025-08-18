import 'package:dartz/dartz.dart';

import '../../../../core/domain/usecases/failures.dart';
import '../../../../injection_container.dart';
import '../../domain/entities/user_search_model_response/user_search_model_response.dart';
import '../../domain/repositories/profiles_repository.dart';
import '../datasources/search_remote_datasource.dart';

class SearchRepositoryImpl implements SearchRepository {
  @override
  Future<Either<Failure, UserSearchModelResponse>> searchProfiles({
    required String query,
    required int perPage,
    required int page,
  }) async {
    final datasource = sl<SearchRemoteDataSource>();

    try {
      final response = await datasource.searchProfiles(query, page: page, perPage: perPage);
      return Right(response.body!);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
