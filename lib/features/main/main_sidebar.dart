import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:virtual_mentor_app_dashboard/core/extensions/extensions.dart';
import 'package:virtual_mentor_app_dashboard/core/router/app_routes.dart';
import 'package:virtual_mentor_app_dashboard/core/utils/app_assets.dart';
import 'package:virtual_mentor_app_dashboard/core/widgets/image/app_image.dart';
import 'package:virtual_mentor_app_dashboard/features/main/main_page.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_text_styles.dart';

class MainSidebar extends StatelessWidget {
  const MainSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MainTabCubit, MainTab>(
      builder: (context, activeTab) {
        return Container(
          width: 220,
          height: double.infinity,
          decoration: const BoxDecoration(
            color: AppColors.screenBackground,
            border: Border(left: BorderSide(color: AppColors.border, width: 1)),
          ),
          child: ListView(
            //crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Brand ──────────────────────────────────
              _Brand(),

              const Divider(height: 1, color: AppColors.border),
              const SizedBox(height: AppSizes.sm),

              // ── Nav items ──────────────────────────────
              _NavItem(
                icon: Icons.grid_view_rounded,
                label: 'المحتوى',
                tab: MainTab.content,
                activeTab: activeTab,
              ),
              _NavItem(
                icon: Icons.people_alt_rounded,
                label: 'المستخدمين',
                tab: MainTab.users,
                activeTab: activeTab,
              ),
              _NavItem(
                icon: Icons.person_outline_rounded,
                label: 'حسابي',
                tab: MainTab.account,
                activeTab: activeTab,
              ),
              _NavItem(
                icon: Icons.lock_outline_rounded,
                label: 'تغيير كلمة المرور',
                tab: MainTab.changePassword,
                activeTab: activeTab,
              ),

              // ── Admin profile ──────────────────────────
              const Divider(height: 1, color: AppColors.border),
              _AdminProfile(),

              // ── Logout ─────────────────────────────────
              _LogoutButton(),
            ],
          ),
        );
      },
    );
  }
}

// ─── Brand ──────────────────────────────────────────────────
class _Brand extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.lg,
        vertical: AppSizes.xl,
      ),
      child: Row(
        children: [
          AppImage.asset(
            assetPath: AppAssets.appLogo,
            width: 50,
            height: 50,
            fit: BoxFit.fill,
          ),

          const SizedBox(width: 10),
          Text(
            context.tr.appName,
            style: AppTextStyles.bodyBold(color: AppColors.primary),
          ),
        ],
      ),
    );
  }
}

// ─── Nav item ───────────────────────────────────────────────
class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final MainTab tab;
  final MainTab activeTab;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.tab,
    required this.activeTab,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = tab == activeTab;
    return InkWell(
      onTap: () => context.read<MainTabCubit>().select(tab),
      borderRadius: BorderRadius.circular(AppSizes.radiusMd),
      child: Container(
        margin: const EdgeInsets.symmetric(
          horizontal: AppSizes.sm,
          vertical: 2,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.md,
          vertical: AppSizes.md,
        ),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.skyBlue : Colors.transparent,
          borderRadius: BorderRadius.circular(AppSizes.radiusMd),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: AppSizes.iconMd,
              color: isSelected ? AppColors.primary : AppColors.textSecondary,
            ),
            const SizedBox(width: AppSizes.sm),
            Expanded(
              child: Text(
                label,
                style: AppTextStyles.labelRegular(
                  color: isSelected
                      ? AppColors.primary
                      : AppColors.textSecondary,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Admin profile ──────────────────────────────────────────
class _AdminProfile extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSizes.lg),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: AppColors.skyBlue,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.border),
            ),
            child: const Icon(
              Icons.person_rounded,
              color: AppColors.primary,
              size: 20,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'مدير النظام',
                  style: AppTextStyles.labelRegular(
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  'admin@gmail.com',
                  style: AppTextStyles.captionRegular(
                    color: AppColors.textSecondary,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.settings_outlined,
              size: 18,
              color: AppColors.textSecondary,
            ),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }
}

// ─── Logout ─────────────────────────────────────────────────
class _LogoutButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.pushNamedAndRemoveUntil(
        context,
        AppRoutes.login,
        (_) => false,
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSizes.lg,
          0,
          AppSizes.lg,
          AppSizes.xl,
        ),
        child: Row(
          children: [
            const Icon(
              Icons.logout_rounded,
              size: 18,
              color: AppColors.textSecondary,
            ),
            const SizedBox(width: 8),
            Text(
              'تسجيل الخروج',
              style: AppTextStyles.labelRegular(color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}
