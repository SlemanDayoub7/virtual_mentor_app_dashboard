import 'package:virtual_mentor_app_dashboard/core/enums/user_role_enum.dart';

class UsersQueryParams {
  final UserRoleEnum? role;
  final bool pagination;
  final int offset;
  final int limit;
  final String? gender;
  final String? search;

  const UsersQueryParams({
    this.role,
    this.pagination = true,
    this.offset = 0,
    this.limit = 10,
    this.gender,
    this.search,
  });

  Map<String, String> toQueryMap() {
    final map = <String, String>{
      'pagination': pagination.toString(),
      'offset': offset.toString(),
      'limit': limit.toString(),
    };
    if (role != null) map['role'] = role!.name;
    if (gender != null && gender!.isNotEmpty) map['profile__gender'] = gender!;
    if (search != null && search!.isNotEmpty) map['search'] = search!;
    return map;
  }

  UsersQueryParams copyWith({
    UserRoleEnum? role,
    bool? pagination,
    int? offset,
    int? limit,
    String? gender,
    String? search,
  }) {
    return UsersQueryParams(
      role: role ?? this.role,
      pagination: pagination ?? this.pagination,
      offset: offset ?? this.offset,
      limit: limit ?? this.limit,
      gender: gender ?? this.gender,
      search: search ?? this.search,
    );
  }
}
