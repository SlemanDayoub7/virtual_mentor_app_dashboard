import 'package:equatable/equatable.dart';
import 'package:virtual_mentor_app_dashboard/core/enums/user_role_enum.dart';

class DashboardUserEntity extends Equatable {
  final int id;
  final String username;
  final String email;
  final String firstName;
  final String lastName;
  final UserRoleEnum role;
  final bool isActive;

  const DashboardUserEntity({
    required this.id,
    required this.username,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.role,
    required this.isActive,
  });

  String get displayName {
    final full = '$firstName $lastName'.trim();
    return full.isNotEmpty ? full : username;
  }

  bool get isAdmin => role == UserRoleEnum.admin;
  bool get isEditor => role == UserRoleEnum.editor;

  DashboardUserEntity copyWith({
    int? id,
    String? username,
    String? email,
    String? firstName,
    String? lastName,
    UserRoleEnum? role,
    bool? isActive,
  }) {
    return DashboardUserEntity(
      id: id ?? this.id,
      username: username ?? this.username,
      email: email ?? this.email,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      role: role ?? this.role,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  List<Object> get props => [
    id,
    username,
    email,
    firstName,
    lastName,
    role,
    isActive,
  ];
}
