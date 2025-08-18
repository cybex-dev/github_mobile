import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/domain/usecases/failures.dart';
import '../../../../core/domain/usecases/usecases.dart';
import '../../../../injection_container.dart';
import '../repositories/search_history_repository.dart';

class RemoveSearchParams extends Equatable {
  final String searchQuery;

  const RemoveSearchParams({required this.searchQuery});

  @override
  List<Object?> get props => [searchQuery];
}

class RemoveSearchUseCase implements UseCase<bool, RemoveSearchParams> {
  @override
  Future<Either<Failure, bool>> call(RemoveSearchParams params) async {
    if (params.searchQuery.isEmpty) {
      return const Left(
        GeneralFailure(message: 'Search query cannot be empty'),
      );
    }

    final repo = sl<SearchHistoryRepository>();
    return repo.removeSearch(query: params.searchQuery);
  }
}
