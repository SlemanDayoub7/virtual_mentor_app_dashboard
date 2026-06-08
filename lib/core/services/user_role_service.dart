import 'package:shared_preferences/shared_preferences.dart';
import 'package:virtual_mentor_app_dashboard/core/enums/user_role_enum.dart';

class UserRoleService {
  // Singleton instance
  static final UserRoleService _instance = UserRoleService._internal();

  factory UserRoleService() => _instance;

  UserRoleService._internal();

  static const _key = 'userRole';

  late UserRoleEnum userRole;

  // Initialize from SharedPreferences or default to guest
  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final roleStr = prefs.getString(_key);

    if (roleStr != null) {
      userRole = UserRoleEnum.values.firstWhere(
        (e) => e.toString() == roleStr,
        orElse: () => UserRoleEnum.none,
      );
    } else {
      userRole = UserRoleEnum.none;
    }
  }

  Future<void> setUserRole(UserRoleEnum role) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, role.toString());
    userRole = role;
  }
}
