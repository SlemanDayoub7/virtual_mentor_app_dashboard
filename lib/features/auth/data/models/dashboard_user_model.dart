class DashboardUserModel {
  final int? id;
  final String? userName;
  final String? email;
  final String? firstName;
  final String? lastName;
  final String? role;
  final bool? isActive;
  const DashboardUserModel({
    this.id,
    this.userName,
    this.email,
    this.firstName,
    this.lastName,
    this.role,
    this.isActive,
  });

  factory DashboardUserModel.fromJson(Map<String, dynamic> json) {
    return DashboardUserModel(
      id: json['id'] as int?,
      userName: json['username'] as String?,
      email: json['email'] as String?,
      firstName: json['first_name'] as String? ?? '',
      lastName: json['last_name'] as String? ?? '',
      role: json['role'] as String?,
      isActive: json['is_active'] as bool?,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'username': userName,
    'email': email,
    'first_name': firstName,
    'last_name': lastName,
    'role': role,
    'is_active': isActive,
  };
}
