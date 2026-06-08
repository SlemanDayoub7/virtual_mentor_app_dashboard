import 'package:flutter/material.dart';
import 'package:virtual_mentor_app_dashboard/features/auth/presentation/pages/login_page.dart';
import 'package:virtual_mentor_app_dashboard/features/main/main_page.dart';

import 'app_routes.dart';

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => const LoginPage());
      case AppRoutes.main:
        return MaterialPageRoute(builder: (_) => const MainPage());
      default:
        return MaterialPageRoute(builder: (_) => const LoginPage());
    }
  }
}
