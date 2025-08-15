import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/domain/usecases/failures.dart';
import '../../../../core/domain/usecases/usecases.dart';
import '../../../../injection_container.dart';
import '../entities/github_profile.dart';
import '../repositories/profiles_repository.dart';

class SearchParams extends Equatable {
  final String query;

  const SearchParams({required this.query});

  @override
  List<Object?> get props => [query];
}

class SearchUseCase implements UseCase<List<GitHubProfile>, SearchParams> {
  @override
  Future<Either<Failure, List<GitHubProfile>>> call(SearchParams params) async {
    if (params.query.isEmpty) {
      return const Left(
        GeneralFailure(message: 'Search query cannot be empty'),
      );
    }

    // Add query length validation, GitHub API has a limit of 2506 characters for search queries
    // Reference: https://docs.github.com/en/rest/search/search?apiVersion=2022-11-28#limitations-on-query-length
    if (params.query.length > 250) {
      return const Left(GeneralFailure(message: 'Search query is too long'));
    }

    final repo = sl<ProfilesRepository>();
    return repo.searchProfiles(params.query);
  }
}
