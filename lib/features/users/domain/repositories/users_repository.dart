import 'package:virtual_mentor_app_dashboard/core/networking/api_result.dart';
import 'package:virtual_mentor_app_dashboard/features/users/data/models/paginated_response.dart';
import 'package:virtual_mentor_app_dashboard/features/users/data/models/users_query_params.dart';
import 'package:virtual_mentor_app_dashboard/features/users/domain/entites/user_entity.dart';

abstract class UsersRepository {
  Future<ApiResult<PaginatedResponse<UserEntity>>> getUsers(
    UsersQueryParams params,
  );
}
