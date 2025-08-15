import 'package:dartz/dartz.dart';

import '../../../../core/domain/usecases/failures.dart';
import '../entities/github_profile.dart';

abstract class ProfilesRepository {
  Future<Either<Failure, List<GitHubProfile>>> searchProfiles(String query);
}
