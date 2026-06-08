// lib/features/auth/presentation/pages/profile_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:virtual_mentor_app_dashboard/core/enums/user_role_enum.dart';
import 'package:virtual_mentor_app_dashboard/core/theme/app_colors.dart';
import 'package:virtual_mentor_app_dashboard/core/theme/app_sizes.dart';
import 'package:virtual_mentor_app_dashboard/core/theme/app_text_styles.dart';
import 'package:virtual_mentor_app_dashboard/core/widgets/buttons/app_button.dart';
import 'package:virtual_mentor_app_dashboard/core/widgets/dialogs/app_snack_bar.dart';
import 'package:virtual_mentor_app_dashboard/core/widgets/text_fields/app_text_field.dart';
import 'package:virtual_mentor_app_dashboard/features/auth/domain/entities/dashboard_user_entity.dart';
import 'package:virtual_mentor_app_dashboard/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:virtual_mentor_app_dashboard/features/auth/presentation/bloc/auth_event.dart';
import 'package:virtual_mentor_app_dashboard/features/auth/presentation/bloc/auth_state.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();

  bool _isEditing = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    // Load user data when page opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AuthBloc>().add(GetMeEvent());
    });
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is GetMeSuccess) {
            _updateControllers(state.user);
            setState(() => _isLoading = false);
          } else if (state is UpdateMeSuccess) {
            AppSnackBar.success(context, 'تم تحديث الملف الشخصي بنجاح');
            setState(() {
              _isEditing = false;
              _isLoading = false;
            });
          } else if (state is AuthError) {
            AppSnackBar.error(context, state.message);
            setState(() => _isLoading = false);
          } else if (state is AuthLoading) {
            setState(() => _isLoading = true);
          }
          // } else if (state is LogoutSuccess) {
          //   // Navigate to login page
          //   Navigator.pushReplacementNamed(context, '/login');
          // }
        },
        child: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            if (state is AuthLoading && state is! GetMeSuccess) {
              return const Center(child: CircularProgressIndicator());
            }

            return SingleChildScrollView(
              padding: EdgeInsets.all(AppSizes.pagePadding),
              child: Column(
                children: [
                  // Profile Image Section
                  _buildProfileImageSection(state),
                  SizedBox(height: AppSizes.vxxl),

                  // Profile Form
                  _buildProfileForm(state),
                  SizedBox(height: AppSizes.vxxl),

                  // Action Buttons
                  _buildActionButtons(),
                  SizedBox(height: AppSizes.vlg),

                  // Danger Zone (for logout)
                  _buildDangerZone(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: Text('الملف الشخصي', style: AppTextStyles.titleBold()),
      centerTitle: true,
      elevation: 0,
      backgroundColor: Colors.transparent,
      actions: [
        if (!_isEditing)
          IconButton(
            onPressed: () {
              setState(() => _isEditing = true);
            },
            icon: Icon(
              Icons.edit_outlined,
              size: AppSizes.iconLg,
              color: AppColors.primary,
            ),
            tooltip: 'تعديل الملف الشخصي',
          ),
      ],
    );
  }

  Widget _buildProfileImageSection(AuthState state) {
    // Since the entity doesn't have avatar field, we'll use username for avatar
    String? username;
    if (state is GetMeSuccess) {
      username = state.user.username;
    }

    return Center(
      // child: ProfileImagePicker(
      //   username: username,
      //   isEditing: _isEditing,
      //   onImageSelected: (imageFile) {
      //     // Handle image upload - you'll need to add avatar field to entity
      //     AppSnackBar.info(context, 'سيتم إضافة دعم الصور قريباً');
      //   },
      // ),
    );
  }

  Widget _buildProfileForm(AuthState state) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Username (read-only or editable based on requirements)
          AppTextField(
            label: 'اسم المستخدم',
            hint: 'أدخل اسم المستخدم',
            controller: _usernameController,
            enabled: false, // Usually username shouldn't be changed
            prefixIcon: Icons.alternate_email_rounded,
            readOnly: true,
          ),
          SizedBox(height: AppSizes.vlg),

          // First Name
          AppTextField(
            label: 'الاسم الأول',
            hint: 'أدخل اسمك الأول',
            controller: _firstNameController,
            enabled: _isEditing,
            prefixIcon: Icons.person_outline,
            validator: (value) {
              if (_isEditing && (value == null || value.isEmpty)) {
                return 'الاسم الأول مطلوب';
              }
              return null;
            },
          ),
          SizedBox(height: AppSizes.vlg),

          // Last Name
          AppTextField(
            label: 'الاسم الأخير',
            hint: 'أدخل اسمك الأخير',
            controller: _lastNameController,
            enabled: _isEditing,
            prefixIcon: Icons.person_outline,
            validator: (value) {
              if (_isEditing && (value == null || value.isEmpty)) {
                return 'الاسم الأخير مطلوب';
              }
              return null;
            },
          ),
          SizedBox(height: AppSizes.vlg),

          // Email (read-only)
          AppTextField(
            label: 'البريد الإلكتروني',
            hint: 'example@email.com',
            controller: _emailController,
            enabled: false,
            prefixIcon: Icons.email_outlined,
            readOnly: true,
          ),
          SizedBox(height: AppSizes.vlg),

          // User Info Cards
          if (state is GetMeSuccess) ...[_buildInfoCard(state.user)],
        ],
      ),
    );
  }

  Widget _buildInfoCard(DashboardUserEntity user) {
    return Container(
      padding: EdgeInsets.all(AppSizes.lg),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppSizes.radiusLg),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          _buildInfoRow(
            icon: Icons.admin_panel_settings_outlined,
            label: 'الدور',
            value: _getRoleName(user.role),
            color: user.isAdmin ? AppColors.primary : AppColors.textSecondary,
          ),
          SizedBox(height: AppSizes.vsm),
          Divider(color: AppColors.border),
          SizedBox(height: AppSizes.vsm),
          _buildInfoRow(
            icon: user.isActive
                ? Icons.check_circle_outline
                : Icons.cancel_outlined,
            label: 'الحالة',
            value: user.isActive ? 'نشط' : 'غير نشط',
            color: user.isActive ? AppColors.success : AppColors.error,
          ),
          SizedBox(height: AppSizes.vsm),
          Divider(color: AppColors.border),
          SizedBox(height: AppSizes.vsm),
          _buildInfoRow(
            icon: Icons.badge_outlined,
            label: 'الاسم الكامل',
            value: user.displayName,
            color: AppColors.textPrimary,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Row(
      children: [
        Icon(icon, size: AppSizes.iconMd, color: color),
        SizedBox(width: AppSizes.sm),
        Expanded(
          flex: 1,
          child: Text(
            label,
            style: AppTextStyles.labelRegular(color: AppColors.textSecondary),
          ),
        ),
        Expanded(
          flex: 2,
          child: Text(
            value,
            style: AppTextStyles.bodyRegular(color: color),
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    if (!_isEditing) return const SizedBox();

    return Row(
      children: [
        Expanded(
          child: AppButton(
            label: 'إلغاء',
            onTap: () {
              setState(() {
                _isEditing = false;
                // Reload original data
                context.read<AuthBloc>().add(GetMeEvent());
              });
            },
            type: AppButtonType.outline,
          ),
        ),
        SizedBox(width: AppSizes.md),
        Expanded(
          child: AppButton(
            label: _isLoading ? 'جاري الحفظ...' : 'حفظ التغييرات',
            onTap: _isLoading ? null : () => _onSaveProfile(),
            type: AppButtonType.primary,
            isLoading: _isLoading,
          ),
        ),
      ],
    );
  }

  Widget _buildDangerZone() {
    return Container(
      margin: EdgeInsets.only(top: AppSizes.vxl),
      padding: EdgeInsets.all(AppSizes.lg),
      decoration: BoxDecoration(
        color: AppColors.error.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppSizes.radiusLg),
        border: Border.all(color: AppColors.error.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'تسجيل الخروج',
            style: AppTextStyles.bodyBold(color: AppColors.error),
          ),
          SizedBox(height: AppSizes.vsm),
          Text(
            'تأكد من حفظ جميع التغييرات قبل تسجيل الخروج',
            style: AppTextStyles.captionRegular(color: AppColors.error),
          ),
          SizedBox(height: AppSizes.vlg),
          AppButton(
            label: 'تسجيل الخروج',
            onTap: () => _showLogoutDialog(),
            type: AppButtonType.danger,
            isFullWidth: true,
          ),
        ],
      ),
    );
  }

  void _updateControllers(DashboardUserEntity user) {
    _usernameController.text = user.username;
    _firstNameController.text = user.firstName;
    _lastNameController.text = user.lastName;
    _emailController.text = user.email;
  }

  void _onSaveProfile() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthBloc>().add(
        UpdateMeEvent(
          firstName: _firstNameController.text.trim(),
          lastName: _lastNameController.text.trim(),
        ),
      );
    }
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('تسجيل الخروج', style: AppTextStyles.titleBold()),
        content: Text(
          'هل أنت متأكد من رغبتك في تسجيل الخروج؟',
          style: AppTextStyles.bodyRegular(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('إلغاء', style: AppTextStyles.labelRegular()),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // context.read<AuthBloc>().add(LogoutEvent());
            },
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: Text(
              'تسجيل الخروج',
              style: AppTextStyles.labelRegular(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }

  String _getRoleName(UserRoleEnum role) {
    switch (role) {
      case UserRoleEnum.admin:
        return 'مدير';
      case UserRoleEnum.editor:
        return 'محرر';

      default:
        return 'غير محدد';
    }
  }
}
