import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class ContentTab extends StatelessWidget {
  const ContentTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        // Top bar
        Container(
          height: 64,
          padding: const EdgeInsets.symmetric(horizontal: 24),
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: AppColors.border)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                'المحتوى',
                style: AppTextStyles.bodyBold(),
              ),
            ],
          ),
        ),
        // Body
        Expanded(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.grid_view_rounded,
                  size: 64,
                  color: AppColors.primary.withOpacity(0.25),
                ),
                const SizedBox(height: 16),
                Text(
                  'إدارة المحتوى',
                  style: AppTextStyles.titleBold(color: AppColors.textPrimary),
                ),
                const SizedBox(height: 8),
                Text(
                  'سيتم إضافة هذه الصفحة قريباً',
                  style: AppTextStyles.labelRegular(),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
