import 'package:virtual_mentor_app_dashboard/core/networking/api_result.dart';
import 'package:virtual_mentor_app_dashboard/features/users/data/models/paginated_response.dart';
import 'package:virtual_mentor_app_dashboard/features/users/data/models/users_query_params.dart';
import 'package:virtual_mentor_app_dashboard/features/users/domain/entites/user_entity.dart';
import 'package:virtual_mentor_app_dashboard/features/users/domain/repositories/users_repository.dart';

class GetUsersUseCase {
  final UsersRepository repository;

  GetUsersUseCase(this.repository);

  Future<ApiResult<PaginatedResponse<UserEntity>>> call(
    UsersQueryParams params,
  ) {
    return repository.getUsers(params);
  }
}
