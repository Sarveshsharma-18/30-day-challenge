import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:login/core/api_client.dart';
import 'package:login/feature/auth/data/auth_repository_impl.dart';
import 'package:login/feature/auth/domain/auth_repository.dart';
import 'package:login/feature/auth/domain/login_usecase.dart';
import 'package:login/feature/auth/presentation/auth_bloc.dart';

final sl = GetIt.instance;

void setupDependencies() {
  sl.registerLazySingleton<Dio>(
    () => Dio(
      BaseOptions(
        baseUrl: ApiClient.baseUrl,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    ),
  );

  sl.registerLazySingleton<ApiClient>(() => ApiClient(sl<Dio>()));

  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl<ApiClient>()),
  );

  sl.registerLazySingleton<LoginUsecase>(
    () => LoginUsecase(sl<AuthRepository>()),
  );
  sl.registerFactory<LoginBloc>(() => LoginBloc(sl<LoginUsecase>()));
}
