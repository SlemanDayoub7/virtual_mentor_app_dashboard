import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:virtual_mentor_app_dashboard/core/di/injection_container.dart';
import 'package:virtual_mentor_app_dashboard/features/main/account_tab.dart';
import 'package:virtual_mentor_app_dashboard/features/main/change_password_tab.dart';
import 'package:virtual_mentor_app_dashboard/features/main/content_tab.dart';
import 'package:virtual_mentor_app_dashboard/features/main/main_sidebar.dart';
import 'package:virtual_mentor_app_dashboard/features/users/data/datasources/users_local_datasource.dart';
import 'package:virtual_mentor_app_dashboard/features/users/data/repositories/users_repository_impl.dart';
import 'package:virtual_mentor_app_dashboard/features/users/domain/usecases/get_users_usecase.dart';
import 'package:virtual_mentor_app_dashboard/features/users/presentation/bloc/users_bloc.dart';
import 'package:virtual_mentor_app_dashboard/features/users/presentation/bloc/users_event.dart';
import 'package:virtual_mentor_app_dashboard/features/users/presentation/widgets/users_content.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_text_styles.dart';

// ─── Tab enum ────────────────────────────────────────────────
enum MainTab { content, users, account, changePassword }

// ─── Cubit ───────────────────────────────────────────────────
class MainTabCubit extends Cubit<MainTab> {
  MainTabCubit() : super(MainTab.users);
  void select(MainTab tab) => emit(tab);
}

// ─── Page ────────────────────────────────────────────────────
class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => MainTabCubit()),
        BlocProvider(create: (_) => sl<UsersBloc>()..add(LoadUsersEvent())),
      ],
      child: const _MainView(),
    );
  }
}

class _MainView extends StatelessWidget {
  const _MainView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screenBackground,
      body: Row(
        children: [
          // ── Sidebar ──────────────────────────────────────
          const MainSidebar(),

          // ── Content area ─────────────────────────────────
          Expanded(
            child: BlocBuilder<MainTabCubit, MainTab>(
              builder: (context, tab) => _buildTab(tab),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTab(MainTab tab) {
    switch (tab) {
      case MainTab.content:
        return const SizedBox();
      case MainTab.users:
        return const UsersContent();
      case MainTab.account:
        return const AccountTab();
      case MainTab.changePassword:
        return const ChangePasswordTab();
    }
  }
}
