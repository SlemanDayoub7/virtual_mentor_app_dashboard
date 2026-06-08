import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_text_styles.dart';

class UsersStatsRow extends StatelessWidget {
  final int totalUsers;
  final int activeUsers;

  const UsersStatsRow({
    super.key,
    required this.totalUsers,
    required this.activeUsers,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            label: 'إجمالي المستخدمين',
            value: totalUsers.toString(),
            icon: Icons.people_alt_rounded,
            iconBgColor: AppColors.skyBlue,
            iconColor: AppColors.primary,
          ),
        ),
        const SizedBox(width: AppSizes.lg),
        Expanded(
          child: _StatCard(
            label: 'المحررين النشطين',
            value: activeUsers.toString(),
            icon: Icons.verified_rounded,
            iconBgColor: const Color(0xFFDCFCE7),
            iconColor: AppColors.success,
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color iconBgColor;
  final Color iconColor;

  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.iconBgColor,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.lg),
      decoration: BoxDecoration(
        color: AppColors.screenBackground,
        borderRadius: BorderRadius.circular(AppSizes.cardRadius),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // right: label + value
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                label,
                style: AppTextStyles.labelRegular(
                  color: AppColors.textSecondary,
                ),
                textDirection: TextDirection.rtl,
              ),
              const SizedBox(height: 4),
              Text(value, style: AppTextStyles.displayBold()),
            ],
          ),
          // left: icon
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: iconBgColor,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
        ],
      ),
    );
  }
}
