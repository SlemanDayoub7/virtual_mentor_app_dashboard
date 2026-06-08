// lib/features/auth/data/mappers/auth_mapper.dart
import 'package:virtual_mentor_app_dashboard/core/enums/user_role_enum.dart';
import 'package:virtual_mentor_app_dashboard/features/auth/data/models/login_response_model.dart';
import 'package:virtual_mentor_app_dashboard/features/auth/domain/entities/login_response_entity.dart';
import 'package:virtual_mentor_app_dashboard/features/auth/domain/entities/dashboard_user_entity.dart';
import 'package:virtual_mentor_app_dashboard/features/auth/data/models/dashboard_user_model.dart';

class AuthMapper {
  // Convert LoginResponseModel to LoginResponseEntity
  static LoginResponseEntity toLoginResponseEntity(LoginResponseModel model) {
    return LoginResponseEntity(
      access: model.access ?? '',
      refresh: model.refresh ?? '',
      role: _mapRoleStringToEnum(model.role),
    );
  }

  // Convert DashboardUserModel to DashboardUserEntity
  static DashboardUserEntity toDashboardUserEntity(DashboardUserModel model) {
    return DashboardUserEntity(
      id: model.id ?? 0,
      email: model.email ?? '',
      firstName: model.firstName ?? '',
      lastName: model.lastName ?? '',
      isActive: model.isActive ?? false,
      username: model.userName ?? '',
      role: _mapRoleStringToEnum(model.role),
      // Add other fields as needed
    );
  }

  // Helper to convert role string to enum
  static UserRoleEnum _mapRoleStringToEnum(String? roleString) {
    switch (roleString?.toLowerCase()) {
      case 'admin':
        return UserRoleEnum.admin;
      case 'editor':
        return UserRoleEnum.editor;

      default:
        return UserRoleEnum.none; // or throw an exception
    }
  }
}
