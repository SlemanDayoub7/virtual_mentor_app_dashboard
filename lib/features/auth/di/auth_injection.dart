// lib/core/di/injection.dart
import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:virtual_mentor_app_dashboard/core/networking/dio_client.dart';
import 'package:virtual_mentor_app_dashboard/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:virtual_mentor_app_dashboard/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:virtual_mentor_app_dashboard/features/auth/domain/repositories/auth_repository.dart';
import 'package:virtual_mentor_app_dashboard/features/auth/domain/usecases/get_me_usecase.dart';
import 'package:virtual_mentor_app_dashboard/features/auth/domain/usecases/login_usecase.dart';
import 'package:virtual_mentor_app_dashboard/features/auth/domain/usecases/update_me_usecase.dart';
import 'package:virtual_mentor_app_dashboard/features/auth/presentation/bloc/auth_bloc.dart';

final getIt = GetIt.instance;

Future<void> initAuthDependencies() async {
  getIt.registerLazySingleton<AuthRemoteDatasource>(
    () => AuthRemoteDatasourceImpl(getIt<DioClient>()),
  );

  // Repositories
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(getIt<AuthRemoteDatasource>()),
  );

  // Use cases
  getIt.registerLazySingleton<LoginUseCase>(
    () => LoginUseCase(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<GetMeUseCase>(
    () => GetMeUseCase(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<UpdateMeUseCase>(
    () => UpdateMeUseCase(getIt<AuthRepository>()),
  );

  // BLoCs
  getIt.registerFactory<AuthBloc>(
    () => AuthBloc(
      loginUseCase: getIt<LoginUseCase>(),
      getMeUseCase: getIt<GetMeUseCase>(),
      updateMeUseCase: getIt<UpdateMeUseCase>(),
    ),
  );
}
