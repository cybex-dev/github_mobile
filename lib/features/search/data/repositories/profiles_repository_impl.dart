import 'package:dartz/dartz.dart';

import '../../../../core/domain/usecases/failures.dart';
import '../../../../injection_container.dart';
import '../../domain/entities/github_profile.dart';
import '../../domain/repositories/profiles_repository.dart';
import '../datasources/profiles_remote_datasource.dart'
    show ProfilesRemoteDataSource;

class ProfilesRepositoryImpl implements ProfilesRepository {
  @override
  Future<Either<Failure, List<GitHubProfile>>> searchProfiles(
    String query,
  ) async {
    final datasource = sl<ProfilesRemoteDataSource>();

    try {
      final profiles = await datasource.searchProfiles(query);
      return Right(profiles);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
