import 'package:virtual_mentor_app_dashboard/core/networking/api_result.dart';
import 'package:virtual_mentor_app_dashboard/features/auth/domain/repositories/auth_repository.dart';

import '../entities/dashboard_user_entity.dart';

class GetMeUseCase {
  final AuthRepository _repository;

  const GetMeUseCase(this._repository);

  Future<ApiResult<DashboardUserEntity>> call() {
    return _repository.getMe();
  }
}
