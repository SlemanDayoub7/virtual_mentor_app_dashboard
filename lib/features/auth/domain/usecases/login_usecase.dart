import 'package:virtual_mentor_app_dashboard/core/networking/api_result.dart';
import 'package:virtual_mentor_app_dashboard/features/auth/domain/repositories/auth_repository.dart';

import '../entities/login_response_entity.dart';

class LoginUseCase {
  final AuthRepository _repository;

  const LoginUseCase(this._repository);

  Future<ApiResult<LoginResponseEntity>> call({
    required String email,
    required String password,
  }) {
    return _repository.login(email: email, password: password);
  }
}
