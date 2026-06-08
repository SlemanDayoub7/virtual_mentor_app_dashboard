// lib/core/di/injection.dart
import 'package:get_it/get_it.dart';

import 'package:virtual_mentor_app_dashboard/core/networking/dio_client.dart';
import 'package:virtual_mentor_app_dashboard/features/users/data/datasources/users_remote_datasource.dart';
import 'package:virtual_mentor_app_dashboard/features/users/data/repositories/users_repository_impl.dart';
import 'package:virtual_mentor_app_dashboard/features/users/domain/repositories/users_repository.dart';
import 'package:virtual_mentor_app_dashboard/features/users/domain/usecases/get_users_usecase.dart';
import 'package:virtual_mentor_app_dashboard/features/users/presentation/bloc/users_bloc.dart';

final getIt = GetIt.instance;

Future<void> initUsersDependencies() async {
  // Data sources
  getIt.registerLazySingleton<UsersRemoteDataSource>(
    () => UsersRemoteDataSourceImpl(dioClient: getIt<DioClient>()),
  );

  // Repositories
  getIt.registerLazySingleton<UsersRepository>(
    () => UsersRepositoryImpl(getIt<UsersRemoteDataSource>()),
  );

  // Use cases
  getIt.registerLazySingleton<GetUsersUseCase>(
    () => GetUsersUseCase(getIt<UsersRepository>()),
  );

  // BLoCs
  getIt.registerFactory<UsersBloc>(
    () => UsersBloc(getUsersUseCase: getIt<GetUsersUseCase>()),
  );
}
