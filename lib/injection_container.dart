import 'package:get_it/get_it.dart';
import 'package:github_mobile/features/search/presentation/bloc/search_profiles_cubit/search_profiles_cubit.dart';

import 'features/search/data/datasources/search_remote_datasource.dart';
import 'features/search/data/repositories/search_repository_impl.dart';
import 'features/search/domain/repositories/profiles_repository.dart';
import 'features/search/domain/usecases/search_usecase.dart';
import 'features/user_profile/data/datasources/user_remote_datasource.dart';
import 'features/user_profile/data/repositories/user_repository_impl.dart';
import 'features/user_profile/domain/repositories/user_repository.dart';
import 'features/user_profile/domain/usecases/get_repos_usecase.dart';
import 'features/user_profile/domain/usecases/get_user_usecase.dart';

final sl = GetIt.instance;

Future<void> init() async {
  /// MARK: Features - Search
  /// Data Sources
  sl.registerLazySingleton(() => SearchRemoteDataSource());

  /// Repositories
  sl.registerLazySingleton<SearchRepository>(() => SearchRepositoryImpl());

  /// Use Cases
  sl.registerLazySingleton(() => SearchUseCase());

  /// Cubit
  sl.registerLazySingleton(() => SearchProfilesCubit());

  /// MARK: Features - User Profile
  /// Data Sources
  sl.registerLazySingleton(() => UserRemoteDataSource());

  /// Repositories
  sl.registerLazySingleton<UserRepository>(() => UserRepositoryImpl());

  /// Use Cases
  sl.registerLazySingleton(() => GetReposUseCase());
  sl.registerLazySingleton(() => GetUserUseCase());

}
