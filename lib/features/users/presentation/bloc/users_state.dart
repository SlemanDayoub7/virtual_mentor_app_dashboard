import 'package:virtual_mentor_app_dashboard/features/users/data/models/users_query_params.dart';
import 'package:virtual_mentor_app_dashboard/features/users/domain/entites/user_entity.dart';

abstract class UsersState {}

class UsersInitial extends UsersState {}

class UsersLoading extends UsersState {}

class UsersLoaded extends UsersState {
  final List<UserEntity> users;

  /// Total count from the server (used for pagination UI)
  final int totalCount;

  final bool hasNext;
  final bool hasPrevious;

  /// Current query params (offset, limit, search, gender, role, …)
  final UsersQueryParams params;

  UsersLoaded({
    required this.users,
    required this.totalCount,
    required this.hasNext,
    required this.hasPrevious,
    required this.params,
  });

  int get currentPage => (params.offset ~/ params.limit) + 1;
  int get totalPages => (totalCount / params.limit).ceil();

  int get activeUsers => users.where((u) => u.isActive).length;

  UsersLoaded copyWith({
    List<UserEntity>? users,
    int? totalCount,
    bool? hasNext,
    bool? hasPrevious,
    UsersQueryParams? params,
  }) {
    return UsersLoaded(
      users: users ?? this.users,
      totalCount: totalCount ?? this.totalCount,
      hasNext: hasNext ?? this.hasNext,
      hasPrevious: hasPrevious ?? this.hasPrevious,
      params: params ?? this.params,
    );
  }
}

class UsersError extends UsersState {
  final String message;
  UsersError(this.message);
}
