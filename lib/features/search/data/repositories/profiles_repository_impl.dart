import 'package:dartz/dartz.dart';
import 'package:github_mobile/core/entities/gh_user_search_model.dart';

import '../../../../core/domain/usecases/failures.dart';
import '../../../../injection_container.dart';
import '../../domain/repositories/profiles_repository.dart';
import '../datasources/profiles_remote_datasource.dart' show ProfilesRemoteDataSource;

class ProfilesRepositoryImpl implements ProfilesRepository {
  @override
  Future<Either<Failure, GHUserSearchModel>> searchProfiles({
    required String query,
    int? perPage,
    int? page,
  }) async {
    final datasource = sl<ProfilesRemoteDataSource>();

    try {
      final response = await datasource.searchProfiles(query, page: page, perPage: perPage);
      return Right(response.body!);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
