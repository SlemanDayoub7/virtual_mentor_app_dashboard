import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:virtual_mentor_app_dashboard/core/enums/user_role_enum.dart';
import 'package:virtual_mentor_app_dashboard/features/users/domain/entites/user_entity.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../bloc/users_bloc.dart';
import '../bloc/users_event.dart';
import '../bloc/users_state.dart';

class UsersTable extends StatelessWidget {
  final UsersLoaded state;

  const UsersTable({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final users = state.users;

    return Column(
      children: [
        // Table header
        Container(
          color: AppColors.cardBackground,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.lg,
            vertical: AppSizes.md,
          ),
          child: Row(
            children: [
              Expanded(
                flex: 3,
                child: Text(
                  'المستخدم',
                  style: AppTextStyles.captionRegular(
                    color: AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.start,
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  'الدور الوظيفي',
                  style: AppTextStyles.captionRegular(
                    color: AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  'الحالة',
                  style: AppTextStyles.captionRegular(
                    color: AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  'الإجراءات',
                  style: AppTextStyles.captionRegular(
                    color: AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
        const Divider(height: 1, color: AppColors.border),

        // Table rows
        if (users.isEmpty)
          Padding(
            padding: const EdgeInsets.all(AppSizes.huge),
            child: Text(
              'لا يوجد مستخدمون',
              style: AppTextStyles.bodyRegular(color: AppColors.textSecondary),
            ),
          )
        else
          ...users.map((user) => _UserRow(user: user)),

        // Pagination footer
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.lg,
            vertical: AppSizes.md,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'عرض ${state.params.offset + 1}-'
                '${state.params.offset + users.length}'
                ' من أصل ${state.totalCount} مستخدم',
                style: AppTextStyles.captionRegular(),
                textDirection: TextDirection.rtl,
              ),
              _PaginationControls(state: state),
            ],
          ),
        ),
      ],
    );
  }
}

class _UserRow extends StatelessWidget {
  final UserEntity user;

  const _UserRow({required this.user});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.lg,
            vertical: AppSizes.md,
          ),
          child: Row(
            children: [
              // User info
              Expanded(
                flex: 3,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    _UserAvatar(user: user),
                    const SizedBox(width: AppSizes.sm),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user.fullName,
                          style: AppTextStyles.labelRegular(
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(user.email, style: AppTextStyles.captionRegular()),
                      ],
                    ),
                  ],
                ),
              ),
              // Role badge
              Expanded(
                flex: 2,
                child: Center(child: _RoleBadge(role: user.role)),
              ),
              // Status
              Expanded(
                flex: 2,
                child: Center(child: _StatusBadge(isActive: user.isActive)),
              ),
              // Actions
              Expanded(
                flex: 2,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.edit_outlined,
                        size: 18,
                        color: AppColors.textSecondary,
                      ),
                      tooltip: 'تعديل',
                    ),
                    IconButton(
                      onPressed: () => _confirmDelete(context, user),
                      icon: const Icon(
                        Icons.delete_outline_rounded,
                        size: 18,
                        color: AppColors.error,
                      ),
                      tooltip: 'حذف',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const Divider(height: 1, color: AppColors.border),
      ],
    );
  }

  void _confirmDelete(BuildContext context, UserEntity user) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('حذف المستخدم', textDirection: TextDirection.rtl),
        content: Text(
          'هل تريد حذف ${user.fullName}؟',
          textDirection: TextDirection.rtl,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // TODO: add DeleteUserEvent when endpoint is ready
            },
            child: const Text('حذف', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }
}

class _UserAvatar extends StatelessWidget {
  final UserEntity user;
  const _UserAvatar({required this.user});

  @override
  Widget build(BuildContext context) {
    if (user.profile.avatar != null) {
      return CircleAvatar(
        radius: 19,
        backgroundImage: NetworkImage(user.profile.avatar!),
      );
    }
    final initials = user.fullName.isNotEmpty ? user.fullName[0] : '?';
    return Container(
      width: 38,
      height: 38,
      decoration: const BoxDecoration(
        color: AppColors.skyBlue,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          initials,
          style: AppTextStyles.labelRegular(color: AppColors.primary),
        ),
      ),
    );
  }
}

class _RoleBadge extends StatelessWidget {
  final UserRoleEnum role;
  const _RoleBadge({required this.role});

  @override
  Widget build(BuildContext context) {
    String label;
    Color bg;
    Color fg;

    switch (role) {
      case UserRoleEnum.admin:
        label = 'Admin';
        bg = const Color(0xFFEDE9FE);
        fg = const Color(0xFF7C3AED);
        break;
      case UserRoleEnum.editor:
        label = 'Editor';
        bg = const Color(0xFFDCFCE7);
        fg = const Color(0xFF16A34A);
        break;
      case UserRoleEnum.student:
        label = 'Student';
        bg = AppColors.skyBlue;
        fg = AppColors.primary;
        break;
      default:
        label = 'Unknown';
        bg = AppColors.grey100;
        fg = AppColors.textSecondary;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppSizes.radiusFull),
        border: Border.all(color: fg.withOpacity(0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: AppTextStyles.captionRegular(color: fg)),
          const SizedBox(width: 2),
          Icon(Icons.keyboard_arrow_down_rounded, size: 14, color: fg),
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final bool isActive;
  const _StatusBadge({required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isActive ? AppColors.success : AppColors.textSecondary,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          isActive ? 'نشط' : 'غير نشط',
          style: AppTextStyles.captionRegular(
            color: isActive ? AppColors.success : AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

class _PaginationControls extends StatelessWidget {
  final UsersLoaded state;
  const _PaginationControls({required this.state});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Next arrow (server-side: offset + limit)
        _PageButton(
          icon: Icons.chevron_right_rounded,
          enabled: state.hasNext,
          onTap: () => context.read<UsersBloc>().add(
            ChangePageEvent(state.params.offset + state.params.limit),
          ),
        ),
        const SizedBox(width: 4),
        // Page numbers
        ...List.generate(state.totalPages, (i) {
          final page = i + 1;
          final isSelected = page == state.currentPage;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: InkWell(
              onTap: () => context.read<UsersBloc>().add(
                ChangePageEvent(i * state.params.limit),
              ),
              borderRadius: BorderRadius.circular(AppSizes.radiusSm),
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(AppSizes.radiusSm),
                  border: isSelected
                      ? null
                      : Border.all(color: AppColors.border),
                ),
                child: Center(
                  child: Text(
                    '$page',
                    style: AppTextStyles.captionRegular(
                      color: isSelected
                          ? AppColors.white
                          : AppColors.textPrimary,
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
        const SizedBox(width: 4),
        // Prev arrow
        _PageButton(
          icon: Icons.chevron_left_rounded,
          enabled: state.hasPrevious,
          onTap: () => context.read<UsersBloc>().add(
            ChangePageEvent(state.params.offset - state.params.limit),
          ),
        ),
      ],
    );
  }
}

class _PageButton extends StatelessWidget {
  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;

  const _PageButton({
    required this.icon,
    required this.enabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: enabled ? onTap : null,
      borderRadius: BorderRadius.circular(AppSizes.radiusSm),
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppSizes.radiusSm),
          border: Border.all(color: AppColors.border),
        ),
        child: Icon(
          icon,
          size: 18,
          color: enabled ? AppColors.textPrimary : AppColors.grey400,
        ),
      ),
    );
  }
}
