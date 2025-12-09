import 'package:get_it/get_it.dart';
import 'package:gardenai/features/login/data/datasources/auth_local_datasource.dart';
import 'package:gardenai/features/login/data/datasources/auth_remote_datasource.dart';
import 'package:gardenai/features/login/data/repositories/auth_repository_impl.dart';
import 'package:gardenai/features/login/domain/repositories/auth_repository.dart';
import 'package:gardenai/features/login/domain/usecases/login_usecase.dart';

final sl = GetIt.instance;

/// Configura a injeção de dependências
Future<void> init() async {
  // Data Sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(),
  );

  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(),
  );

  // Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );

  // Use Cases
  sl.registerLazySingleton(() => LoginUseCase(sl()));
}

