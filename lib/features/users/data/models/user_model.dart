import 'package:virtual_mentor_app_dashboard/core/enums/user_role_enum.dart';
import 'package:virtual_mentor_app_dashboard/features/users/domain/entites/user_entity.dart';

class ProfileModel extends ProfileEntity {
  const ProfileModel({
    required super.id,
    super.avatar,
    required super.phone,
    required super.address,
    super.birthDate,
    required super.gender,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['id'] as int,
      avatar: json['avatar'] as String?,
      phone: (json['phone'] as String?) ?? '',
      address: (json['address'] as String?) ?? '',
      birthDate: json['birth_date'] as String?,
      gender: (json['gender'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'avatar': avatar,
    'phone': phone,
    'address': address,
    'birth_date': birthDate,
    'gender': gender,
  };
}

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.email,
    required super.firstName,
    required super.lastName,
    required super.role,
    required super.isActive,
    required ProfileModel super.profile,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int,
      email: (json['email'] as String?) ?? '',
      firstName: (json['first_name'] as String?) ?? '',
      lastName: (json['last_name'] as String?) ?? '',
      role: UserRoleEnum.values.byName(json['role'] as String),
      isActive: (json['is_active'] as bool?) ?? false,
      profile: ProfileModel.fromJson(json['profile'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'email': email,
    'first_name': firstName,
    'last_name': lastName,
    'role': role.name,
    'is_active': isActive,
    'profile': (profile as ProfileModel).toJson(),
  };
}
