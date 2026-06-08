import 'package:virtual_mentor_app_dashboard/core/networking/api_result.dart';
import 'package:virtual_mentor_app_dashboard/features/users/data/datasources/users_remote_datasource.dart';
import 'package:virtual_mentor_app_dashboard/features/users/data/models/paginated_response.dart';
import 'package:virtual_mentor_app_dashboard/features/users/data/models/users_query_params.dart';
import 'package:virtual_mentor_app_dashboard/features/users/domain/entites/user_entity.dart';
import 'package:virtual_mentor_app_dashboard/features/users/domain/repositories/users_repository.dart';

class UsersRepositoryImpl implements UsersRepository {
  final UsersRemoteDataSource remoteDataSource;

  UsersRepositoryImpl(this.remoteDataSource);

  @override
  Future<ApiResult<PaginatedResponse<UserEntity>>> getUsers(
    UsersQueryParams params,
  ) {
    return remoteDataSource.getUsers(params);
  }
}
