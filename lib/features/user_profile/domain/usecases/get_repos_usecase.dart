import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/domain/usecases/failures.dart';
import '../../../../core/domain/usecases/usecases.dart';
import '../../../../injection_container.dart';
import '../entities/repository/repository_model.dart';
import '../repositories/user_repository.dart';

class GetReposParams extends Equatable {
  final String username;
  final int? perPage;
  final int? page;

  const GetReposParams({required this.username, this.perPage = 100, this.page = 1});

  @override
  List<Object?> get props => [username, perPage, page];
}

class GetReposUseCase implements UseCase<List<RepositoryModel>, GetReposParams> {
  @override
  Future<Either<Failure, List<RepositoryModel>>> call(GetReposParams params) async {
    if (params.username.isEmpty) {
      return const Left(
        GeneralFailure(message: 'Search query cannot be empty'),
      );
    }

    // Add query length validation, GitHub API has a limit of 2506 characters for search queries
    // Reference: https://docs.github.com/en/rest/search/search?apiVersion=2022-11-28#limitations-on-query-length
    if (params.username.length > 250) {
      return const Left(GeneralFailure(message: 'Search query is too long'));
    }

    if (params.page != null && params.page! < 1) {
      return const Left(GeneralFailure(message: 'Page number must be greater than 0'));
    }
    if (params.perPage != null && (params.perPage! < 1 || params.perPage! > 100)) {
      return const Left(GeneralFailure(message: 'Per page must be between 1 and 100'));
    }

    final repo = sl<UserRepository>();
    return repo.getRepositories(params.username, page: params.page, perPage: params.perPage);
  }
}
