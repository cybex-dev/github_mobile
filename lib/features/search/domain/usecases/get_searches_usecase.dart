import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/domain/usecases/failures.dart';
import '../../../../core/domain/usecases/usecases.dart';
import '../../../../injection_container.dart';
import '../repositories/search_history_repository.dart';

class GetSearchesUseCase implements UseCase<List<String>, NoParams> {
  @override
  Future<Either<Failure, List<String>>> call(NoParams params) async {
    final repo = sl<SearchHistoryRepository>();
    return repo.getSearches();
  }
}