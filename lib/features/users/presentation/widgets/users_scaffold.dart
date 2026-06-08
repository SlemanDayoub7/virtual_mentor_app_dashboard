import 'package:flutter/material.dart';
import 'package:virtual_mentor_app_dashboard/features/users/presentation/widgets/users_content.dart';

import '../../../../core/theme/app_colors.dart';

import 'users_sidebar.dart';

class UsersScaffold extends StatelessWidget {
  const UsersScaffold({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screenBackground,
      body: Row(
        children: [
          const UsersSidebar(),
          const Expanded(child: UsersContent()),
        ],
      ),
    );
  }
}
