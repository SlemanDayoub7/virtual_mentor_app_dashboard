import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../bloc/users_bloc.dart';
import '../bloc/users_event.dart';
import '../bloc/users_state.dart';
import 'users_table.dart';
import 'users_stats_row.dart';

class UsersContent extends StatefulWidget {
  const UsersContent({super.key});

  @override
  State<UsersContent> createState() => _UsersContentState();
}

class _UsersContentState extends State<UsersContent> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Top bar
        Container(
          height: 64,
          padding: const EdgeInsets.symmetric(horizontal: AppSizes.xxl),
          decoration: const BoxDecoration(
            color: AppColors.screenBackground,
            border: Border(bottom: BorderSide(color: AppColors.border)),
          ),
          child: Row(
            children: [
              // Search bar
              Expanded(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: SizedBox(
                    width: 260,
                    height: 40,
                    child: TextField(
                      controller: _searchController,
                      textAlign: TextAlign.right,
                      textDirection: TextDirection.rtl,
                      decoration: InputDecoration(
                        hintText: 'ابحث في المستخدمين...',
                        hintStyle: AppTextStyles.captionRegular(),
                        prefixIcon: const Icon(
                          Icons.search_rounded,
                          size: 18,
                          color: AppColors.textSecondary,
                        ),
                        filled: true,
                        fillColor: AppColors.cardBackground,
                        contentPadding: EdgeInsets.zero,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            AppSizes.radiusMd,
                          ),
                          borderSide: const BorderSide(color: AppColors.border),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            AppSizes.radiusMd,
                          ),
                          borderSide: const BorderSide(color: AppColors.border),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            AppSizes.radiusMd,
                          ),
                          borderSide: const BorderSide(
                            color: AppColors.primary,
                            width: 1.5,
                          ),
                        ),
                      ),
                      onChanged: (q) =>
                          context.read<UsersBloc>().add(SearchUsersEvent(q)),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppSizes.lg),
              // Nav label
              Text(
                'المستخدمين',
                style: AppTextStyles.bodyBold(color: AppColors.textPrimary),
              ),
            ],
          ),
        ),

        // Main scrollable content
        Expanded(
          child: BlocBuilder<UsersBloc, UsersState>(
            builder: (context, state) {
              if (state is UsersLoading) {
                return const Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                );
              }
              if (state is UsersError) {
                return Center(child: Text(state.message));
              }
              if (state is UsersLoaded) {
                return SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSizes.xxl),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Page header
                      const SizedBox(height: AppSizes.md),
                      Text(
                        'إدارة المستخدمين',
                        style: AppTextStyles.displayBold(),
                        textDirection: TextDirection.rtl,
                      ),
                      const SizedBox(height: AppSizes.vsm),
                      Text(
                        'تحكم في صلاحيات الوصول وإدارة فريق العمل الخاص بك',
                        style: AppTextStyles.labelRegular(
                          color: AppColors.textSecondary,
                        ),
                        textDirection: TextDirection.rtl,
                      ),
                      const SizedBox(height: AppSizes.vxxl),

                      // Stats row
                      UsersStatsRow(
                        totalUsers: state.totalCount,
                        activeUsers: state.activeUsers,
                      ),
                      const SizedBox(height: AppSizes.vxxl),

                      // Table card
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.screenBackground,
                          borderRadius: BorderRadius.circular(
                            AppSizes.cardRadius,
                          ),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          children: [
                            // Table header row
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSizes.lg,
                                vertical: AppSizes.md,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  // Add user button
                                  ElevatedButton.icon(
                                    onPressed: () {},
                                    icon: const Icon(
                                      Icons.add_rounded,
                                      size: 16,
                                      color: AppColors.white,
                                    ),
                                    label: Text(
                                      'إضافة محرر',
                                      style: AppTextStyles.labelRegular(
                                        color: AppColors.white,
                                      ),
                                    ),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.primary,
                                      foregroundColor: AppColors.white,
                                      elevation: 0,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: AppSizes.lg,
                                        vertical: AppSizes.sm,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          AppSizes.radiusMd,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Divider(height: 1, color: AppColors.border),
                            UsersTable(state: state),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ],
    );
  }
}
