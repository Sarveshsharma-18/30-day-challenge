// import 'package:clean_login/core/api_client.dart';
// import 'package:clean_login/features/auth/data/auth_repository_impl.dart';
// import 'package:clean_login/features/auth/domain/auth_repository.dart';
// import 'package:clean_login/features/auth/domain/login_usecase.dart';
// import 'package:clean_login/features/auth/presentation/auth_bloc.dart';

// import 'package:dio/dio.dart';
// import 'package:get_it/get_it.dart';

// final getIt = GetIt.instance;

// void setupDependencies() {
//   // 1. Register Dio
//   getIt.registerLazySingleton<Dio>(
//     () => Dio(
//       BaseOptions(
//         baseUrl: ApiClient.baseUrl,
//         connectTimeout: const Duration(seconds: 15),
//         receiveTimeout: const Duration(seconds: 15),
//         headers: {
//           'Content-Type': 'application/json',
//           'Accept': 'application/json',
//         },
//       ),
//     ),
//   );

//   // 2. Register API Client
//   getIt.registerLazySingleton<ApiClient>(() => ApiClient(getIt<Dio>()));

//   // 3. Register Repository
//   getIt.registerLazySingleton<AuthRepository>(
//     () => AuthRepositoryImpl(getIt<ApiClient>()),
//   );

//   // 4. Register UseCase
//   getIt.registerLazySingleton<LoginUseCase>(
//     () => LoginUseCase(getIt<AuthRepository>()),
//   );

//   // 5. Register BLoC
//   getIt.registerFactory<AuthBloc>(() => AuthBloc(getIt<LoginUseCase>()));
// }

import 'package:clean_login/core/api_client.dart';
import 'package:clean_login/features/auth/data/auth_repository_impl.dart';
import 'package:clean_login/features/auth/domain/auth_repository.dart';
import 'package:clean_login/features/auth/domain/login_usecase.dart';
import 'package:clean_login/features/auth/presentation/auth_bloc.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;
void setupDependencies() {
  getIt.registerLazySingleton<Dio>(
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

  getIt.registerLazySingleton<ApiClient>(() => ApiClient(getIt<Dio>()));

  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(getIt<ApiClient>()),
  );

  getIt.registerLazySingleton<LoginUseCase>(
    () => LoginUseCase(getIt<AuthRepository>()),
  );
  getIt.registerLazySingleton<AuthBloc>(() => AuthBloc(getIt<LoginUseCase>()));
}
