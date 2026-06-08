import 'package:virtual_mentor_app_dashboard/core/enums/user_role_enum.dart';

class ProfileEntity {
  final int id;
  final String? avatar;
  final String phone;
  final String address;
  final String? birthDate;
  final String gender;

  const ProfileEntity({
    required this.id,
    this.avatar,
    required this.phone,
    required this.address,
    this.birthDate,
    required this.gender,
  });
}

class UserEntity {
  final int id;
  final String email;
  final String firstName;
  final String lastName;
  final UserRoleEnum role;
  final bool isActive;
  final ProfileEntity profile;

  const UserEntity({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.role,
    required this.isActive,
    required this.profile,
  });

  String get fullName {
    final full = '$firstName $lastName'.trim();
    return full.isEmpty ? email : full;
  }
}
