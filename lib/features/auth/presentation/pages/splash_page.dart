import 'package:flutter/material.dart';
import 'package:virtual_mentor_app_dashboard/core/router/app_routes.dart';
import 'package:virtual_mentor_app_dashboard/core/storage/secure_storage_helper.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _checkAuth();
  }

  Future<void> _checkAuth() async {
    final hasToken = await SecureStorageHelper.hasTokens();
    if (!mounted) return;

    Navigator.pushNamedAndRemoveUntil(
      context,
      hasToken ? AppRoutes.main : AppRoutes.login,
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}
