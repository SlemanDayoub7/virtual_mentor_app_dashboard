import 'package:equatable/equatable.dart';
import 'package:virtual_mentor_app_dashboard/core/enums/user_role_enum.dart';

class LoginResponseEntity extends Equatable {
  final String access;
  final String refresh;
  final UserRoleEnum role;

  const LoginResponseEntity({
    required this.access,
    required this.refresh,
    required this.role,
  });

  /// Only admin and editor are allowed via dashboard endpoint.
  bool get isAllowedRole =>
      role == UserRoleEnum.admin || role == UserRoleEnum.editor;
  @override
  List<Object> get props => [access, refresh, role];
}
