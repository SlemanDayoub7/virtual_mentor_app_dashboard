// lib/features/auth/data/repositories/auth_repository_impl.dart
import 'package:virtual_mentor_app_dashboard/core/networking/api_result.dart';
import 'package:virtual_mentor_app_dashboard/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:virtual_mentor_app_dashboard/features/auth/data/mappers/auth_mapper.dart';
import 'package:virtual_mentor_app_dashboard/features/auth/domain/repositories/auth_repository.dart';
import '../../domain/entities/dashboard_user_entity.dart';
import '../../domain/entities/login_response_entity.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource _remoteDatasource;

  const AuthRepositoryImpl(this._remoteDatasource);

  @override
  Future<ApiResult<LoginResponseEntity>> login({
    required String email,
    required String password,
  }) async {
    final result = await _remoteDatasource.login(
      email: email,
      password: password,
    );

    // Map the result from Model to Entity
    return result.when(
      success: (model) =>
          ApiResult.success(AuthMapper.toLoginResponseEntity(model)),
      failure: (error) => ApiResult.failure(error),
    );
  }

  @override
  Future<ApiResult<DashboardUserEntity>> getMe() async {
    final result = await _remoteDatasource.getMe();

    return result.when(
      success: (model) =>
          ApiResult.success(AuthMapper.toDashboardUserEntity(model)),
      failure: (error) => ApiResult.failure(error),
    );
  }

  @override
  Future<ApiResult<DashboardUserEntity>> updateMe({
    String? firstName,
    String? lastName,
  }) async {
    final result = await _remoteDatasource.updateMe(
      firstName: firstName,
      lastName: lastName,
    );

    return result.when(
      success: (model) =>
          ApiResult.success(AuthMapper.toDashboardUserEntity(model)),
      failure: (error) => ApiResult.failure(error),
    );
  }
}
