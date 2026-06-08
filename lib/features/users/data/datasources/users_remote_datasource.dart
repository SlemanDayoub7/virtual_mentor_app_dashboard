import 'package:virtual_mentor_app_dashboard/core/networking/api_error_handler.dart';
import 'package:virtual_mentor_app_dashboard/core/networking/api_result.dart';
import 'package:virtual_mentor_app_dashboard/core/networking/dio_client.dart';
import 'package:virtual_mentor_app_dashboard/features/users/data/models/paginated_response.dart';
import 'package:virtual_mentor_app_dashboard/features/users/data/models/user_model.dart';
import 'package:virtual_mentor_app_dashboard/features/users/data/models/users_query_params.dart';

abstract class UsersRemoteDataSource {
  Future<ApiResult<PaginatedResponse<UserModel>>> getUsers(
    UsersQueryParams params,
  );
}

class UsersRemoteDataSourceImpl implements UsersRemoteDataSource {
  final DioClient dioClient;

  UsersRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<ApiResult<PaginatedResponse<UserModel>>> getUsers(
    UsersQueryParams params,
  ) async {
    try {
      final response = await dioClient.dio.get(
        '/dashboard/users/',
        queryParameters: params.toQueryMap(),
      );

      final decoded = response.data;

      // pagination=true  →  { count, has_next, ..., results: [...] }
      // pagination=false →  [ ... ]
      if (decoded is List) {
        final users = decoded
            .map((e) => UserModel.fromJson(e as Map<String, dynamic>))
            .toList();
        return ApiResult.success(
          PaginatedResponse<UserModel>(
            count: users.length,
            hasNext: false,
            hasPrevious: false,
            limit: params.limit,
            offset: params.offset,
            results: users,
          ),
        );
      }

      return ApiResult.success(
        PaginatedResponse.fromJson(
          decoded as Map<String, dynamic>,
          UserModel.fromJson,
        ),
      );
    } catch (e) {
      return ApiResult.failure(ErrorHandler.handle(e));
    }
  }
}
