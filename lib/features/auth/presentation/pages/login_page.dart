// lib/features/auth/presentation/pages/login_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:virtual_mentor_app_dashboard/core/extensions/extensions.dart';
import 'package:virtual_mentor_app_dashboard/core/router/app_routes.dart';
import 'package:virtual_mentor_app_dashboard/core/theme/app_colors.dart';
import 'package:virtual_mentor_app_dashboard/core/theme/app_sizes.dart';
import 'package:virtual_mentor_app_dashboard/core/theme/app_text_styles.dart';
import 'package:virtual_mentor_app_dashboard/core/utils/app_assets.dart';
import 'package:virtual_mentor_app_dashboard/core/widgets/buttons/app_button.dart';
import 'package:virtual_mentor_app_dashboard/core/widgets/dialogs/app_snack_bar.dart';
import 'package:virtual_mentor_app_dashboard/core/widgets/image/app_image.dart';
import 'package:virtual_mentor_app_dashboard/core/widgets/text_fields/app_text_field.dart';
import 'package:virtual_mentor_app_dashboard/features/auth/presentation/pages/profile_page.dart';

import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _emailFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();

  bool _isPasswordVisible = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is LoginSuccess) {
            AppSnackBar.success(context, 'تم تسجيل الدخول بنجاح');
            // // Navigate to dashboard on successful login
            Navigator.pushNamedAndRemoveUntil(
              context,
              AppRoutes.main,
              (route) => false,
            );
          } else if (state is AuthError) {
            // Show error message
            AppSnackBar.error(context, state.message);
          }
        },
        builder: (context, state) {
          final isLoading = state is AuthLoading;

          return SafeArea(
            child: Center(
              child: SizedBox(
                width: 548,
                // height: 1,
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSizes.pagePadding,
                    vertical: AppSizes.pageVerticalPadding,
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Back button (optional)
                        if (Navigator.canPop(context))
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: Icon(
                              Icons.arrow_back_ios_new_rounded,
                              size: AppSizes.iconLg,
                              color: AppColors.textPrimary,
                            ),
                            padding: EdgeInsets.zero,
                            alignment: Alignment.centerLeft,
                          ),
                        SizedBox(height: AppSizes.vxxl),

                        // Logo / Brand Section
                        Center(
                          child: Column(
                            children: [
                              AppImage.asset(
                                assetPath: AppAssets.appLogo,
                                width: 97,
                                height: 97,
                                fit: BoxFit.fill,
                              ),
                              SizedBox(height: AppSizes.vlg),
                              Text(
                                context.tr.appName,
                                style: AppTextStyles.displayBold(
                                  color: AppColors.primary,
                                ),
                              ),
                              SizedBox(height: AppSizes.vgiant),

                              Text(
                                context.tr.loginTitle,
                                style: AppTextStyles.displayBold(),
                              ),
                              SizedBox(height: AppSizes.vsm),
                              Text(
                                context.tr.loginSubtitle,
                                style: AppTextStyles.headingS(
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: AppSizes.huge),

                        // Login Form
                        AppTextField(
                          label: context.tr.email,
                          hint: 'example@gmail.com',
                          controller: _emailController,
                          focusNode: _emailFocusNode,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          suffixIcon: Icons.email_outlined,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your email';
                            }
                            if (!value.contains('@') || !value.contains('.')) {
                              return 'Please enter a valid email address';
                            }
                            return null;
                          },
                          // onFieldSubmitted: (_) {
                          //   FocusScope.of(context).requestFocus(_passwordFocusNode);
                          // },
                        ),
                        SizedBox(height: AppSizes.vxxxl),

                        AppTextField(
                          label: context.tr.password,
                          hint: '',
                          controller: _passwordController,
                          focusNode: _passwordFocusNode,
                          isPassword: true,
                          textInputAction: TextInputAction.done,

                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your password';
                            }
                            // if (value.length < 6) {
                            //   return 'Password must be at least 6 characters';
                            // }
                            return null;
                          },
                          // onFieldSubmitted: (_) {
                          //   if (_formKey.currentState?.validate() ?? false) {
                          //     _onLogin(context);
                          //   }
                          // },
                        ),
                        SizedBox(height: AppSizes.vxxxl),

                        // Forgot Password
                        Row(
                          children: [
                            TextButton(
                              onPressed: () {},
                              style: TextButton.styleFrom(
                                padding: EdgeInsets.zero,
                                minimumSize: Size.zero,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                              child: Text(
                                context.tr.forgotPassword,
                                style: AppTextStyles.labelRegular(
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: AppSizes.vxxxl),

                        // Login Button
                        AppButton(
                          label: context.tr.login,
                          onTap: isLoading ? null : () => _onLogin(context),
                          //  () {
                          //   Navigator.pushNamedAndRemoveUntil(
                          //     context,
                          //     AppRoutes.main,
                          //     (route) => false,
                          //   );
                          // },
                          type: AppButtonType.primary,
                          isFullWidth: true,
                          // isLoading: isLoading,
                        ),
                        SizedBox(height: AppSizes.huge),
                        Divider(height: 1, color: AppColors.textSecondary),
                        SizedBox(height: AppSizes.vxxxl),
                        Container(
                          color: AppColors.skyBlue,
                          padding: EdgeInsets.symmetric(
                            vertical: 24,
                            horizontal: 9.5,
                          ),
                          child: Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Icon(Icons.warning, size: 22),
                                Expanded(
                                  child: Align(
                                    alignment: AlignmentGeometry.center,
                                    child: Text(
                                      context.tr.loginNote,
                                      style: AppTextStyles.bodyRegular(),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void _onLogin(BuildContext context) {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthBloc>().add(
        LoginEvent(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        ),
      );
    }
  }
}
