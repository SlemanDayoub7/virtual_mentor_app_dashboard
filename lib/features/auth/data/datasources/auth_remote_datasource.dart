import 'package:dio/dio.dart';
import 'package:virtual_mentor_app_dashboard/core/networking/api_constants.dart';
import 'package:virtual_mentor_app_dashboard/core/networking/api_error_handler.dart';
import 'package:virtual_mentor_app_dashboard/core/networking/api_result.dart';
import 'package:virtual_mentor_app_dashboard/core/networking/dio_client.dart';

import '../../../../core/storage/secure_storage_helper.dart';
import '../models/dashboard_user_model.dart';
import '../models/login_response_model.dart';

abstract class AuthRemoteDatasource {
  Future<ApiResult<LoginResponseModel>> login({
    required String email,
    required String password,
  });

  Future<ApiResult<DashboardUserModel>> getMe();

  Future<ApiResult<DashboardUserModel>> updateMe({
    String? firstName,
    String? lastName,
  });
}

class AuthRemoteDatasourceImpl implements AuthRemoteDatasource {
  final DioClient _client;

  const AuthRemoteDatasourceImpl(this._client);

  // ─── POST /dashboard/auth/login/ ──────────────────────────
  @override
  Future<ApiResult<LoginResponseModel>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _client.dio.post(
        ApiConstants.dashboardLogin,
        data: {'email': email, 'password': password},
      );

      final model = LoginResponseModel.fromJson(
        response.data as Map<String, dynamic>,
      );

      // Persist tokens right after successful login
      await SecureStorageHelper.saveTokens(
        accessToken: model.access ?? '',
        refreshToken: model.refresh ?? '',
      );

      return ApiResult.success(model);
    } catch (e) {
      return ApiResult.failure(ErrorHandler.handle(e));
    }
  }

  // ─── GET /dashboard/users/me/ ─────────────────────────────
  @override
  Future<ApiResult<DashboardUserModel>> getMe() async {
    try {
      final response = await _client.dio.get(ApiConstants.dashboardMe);

      final model = DashboardUserModel.fromJson(
        response.data as Map<String, dynamic>,
      );
      print(model);
      return ApiResult.success(model);
    } catch (e) {
      return ApiResult.failure(ErrorHandler.handle(e));
    }
  }

  // ─── PATCH /dashboard/users/me/ ───────────────────────────
  @override
  Future<ApiResult<DashboardUserModel>> updateMe({
    String? firstName,
    String? lastName,
  }) async {
    try {
      // Build only non-null fields
      final Map<String, dynamic> body = {};
      if (firstName != null) body['first_name'] = firstName;
      if (lastName != null) body['last_name'] = lastName;

      final response = await _client.dio.patch(
        ApiConstants.dashboardMe,
        data: body,
      );

      final model = DashboardUserModel.fromJson(
        response.data as Map<String, dynamic>,
      );

      return ApiResult.success(model);
    } catch (e) {
      return ApiResult.failure(ErrorHandler.handle(e));
    }
  }
}
