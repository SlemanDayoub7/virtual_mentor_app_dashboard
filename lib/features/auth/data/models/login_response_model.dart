class LoginResponseModel {
  final String? access;
  final String? refresh;
  final String? role;
  const LoginResponseModel({this.access, this.refresh, this.role});

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      access: json['access'] as String?,
      refresh: json['refresh'] as String?,
      role: json['role'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'access': access,
    'refresh': refresh,
    'role': role,
  };
}
