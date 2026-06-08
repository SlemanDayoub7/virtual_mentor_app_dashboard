import 'package:virtual_mentor_app_dashboard/core/networking/api_result.dart';
import 'package:virtual_mentor_app_dashboard/features/auth/domain/repositories/auth_repository.dart';

import '../entities/dashboard_user_entity.dart';

class UpdateMeUseCase {
  final AuthRepository _repository;

  const UpdateMeUseCase(this._repository);

  Future<ApiResult<DashboardUserEntity>> call({
    String? firstName,
    String? lastName,
  }) {
    return _repository.updateMe(firstName: firstName, lastName: lastName);
  }
}
