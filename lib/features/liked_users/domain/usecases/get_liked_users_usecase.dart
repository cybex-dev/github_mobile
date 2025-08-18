import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:github_mobile/features/search/domain/entities/user_search_model/user_search_model.dart';

import '../../../../core/domain/usecases/failures.dart';
import '../../../../core/domain/usecases/usecases.dart';
import '../../../../injection_container.dart';
import '../repositories/liked_user_repository.dart';

class GetLikedUsersParams extends Equatable {
  const GetLikedUsersParams();

  @override
  List<Object?> get props => [];
}

class GetLikedUsersUseCase implements UseCase<List<UserSearchModel>, GetLikedUsersParams> {
  @override
  Future<Either<Failure, List<UserSearchModel>>> call(GetLikedUsersParams params) async {
    final repo = sl<LikedUserRepository>();
    return repo.getLikedUsers();
  }
}
