import 'package:get_it/get_it.dart';
import 'package:github_mobile/features/search/presentation/bloc/search_profiles_cubit/search_profiles_cubit.dart';

import 'features/search/data/datasources/profiles_remote_datasource.dart';
import 'features/search/data/repositories/profiles_repository_impl.dart';
import 'features/search/domain/repositories/profiles_repository.dart';
import 'features/search/domain/usecases/search_usecase.dart';

final sl = GetIt.instance;

Future<void> init() async {
  /// MARK: Features - Search
  /// Data Sources
  sl.registerLazySingleton(() => ProfilesRemoteDataSource());

  /// Repositories
  sl.registerLazySingleton<ProfilesRepository>(() => ProfilesRepositoryImpl());

  /// Use Cases
  sl.registerLazySingleton(() => SearchUseCase());

  /// Cubit
  sl.registerLazySingleton(() => SearchProfilesCubit());
}
