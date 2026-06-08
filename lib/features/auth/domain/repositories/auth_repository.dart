import 'package:virtual_mentor_app_dashboard/core/networking/api_result.dart';

import '../entities/dashboard_user_entity.dart';
import '../entities/login_response_entity.dart';

abstract class AuthRepository {
  /// POST /dashboard/auth/login/
  Future<ApiResult<LoginResponseEntity>> login({
    required String email,
    required String password,
  });

  /// GET /dashboard/users/me/
  Future<ApiResult<DashboardUserEntity>> getMe();

  /// PATCH /dashboard/users/me/
  Future<ApiResult<DashboardUserEntity>> updateMe({
    String? firstName,
    String? lastName,
  });
}
