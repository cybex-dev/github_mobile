import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:github_mobile/features/search/domain/entities/user_search_model/user_search_model.dart';
import 'package:github_mobile/features/user_profile/domain/entities/gh_profile/gh_profile.dart';
import 'package:github_mobile/features/user_profile/domain/entities/gh_repo/gh_repo.dart';
import 'package:github_mobile/features/user_profile/domain/repositories/user_repository.dart';

import '../../../../core/domain/usecases/failures.dart';
import '../../../../core/domain/usecases/usecases.dart';
import '../../../../injection_container.dart';
import '../../../search/domain/entities/user_search_model_response/user_search_model_response.dart';
import '../repositories/liked_user_repository.dart';

class RemoveLikedUserParams extends Equatable {
  final String username;
  const RemoveLikedUserParams(this.username);

  @override
  List<Object?> get props => [username];
}

class RemoveLikeUserUseCase implements UseCase<void, RemoveLikedUserParams> {
  @override
  Future<Either<Failure, void>> call(RemoveLikedUserParams params) async {
    final repo = sl<LikedUserRepository>();
    return repo.removeLikedUser(params.username);
  }
}
