import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/domain/usecases/failures.dart';
import '../../../../core/domain/usecases/usecases.dart';
import '../../../../injection_container.dart';
import '../entities/user_search_model_response/user_search_model_response.dart';
import '../repositories/profiles_repository.dart';

class SearchParams extends Equatable {
  final String query;
  final int? perPage;
  final int? page;

  const SearchParams({required this.query, this.perPage = 100, this.page = 1});

  @override
  List<Object?> get props => [query, perPage, page];
}

class SearchUseCase implements UseCase<UserSearchModelResponse, SearchParams> {
  @override
  Future<Either<Failure, UserSearchModelResponse>> call(SearchParams params) async {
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

    if (params.page != null && params.page! < 1) {
      return const Left(GeneralFailure(message: 'Page number must be greater than 0'));
    }
    if (params.perPage != null && (params.perPage! < 1 || params.perPage! > 100)) {
      return const Left(GeneralFailure(message: 'Per page must be between 1 and 100'));
    }

    final repo = sl<SearchRepository>();
    return repo.searchProfiles(query: params.query, page: params.page, perPage: params.perPage);
  }
}
