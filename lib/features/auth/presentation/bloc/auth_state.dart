// lib/features/auth/presentation/bloc/auth_state.dart
import 'package:equatable/equatable.dart';
import 'package:virtual_mentor_app_dashboard/core/networking/api_result.dart';
import 'package:virtual_mentor_app_dashboard/features/auth/domain/entities/dashboard_user_entity.dart';
import 'package:virtual_mentor_app_dashboard/features/auth/domain/entities/login_response_entity.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

// Initial state
class AuthInitial extends AuthState {}

// Loading states
class AuthLoading extends AuthState {}

// Login states
class LoginSuccess extends AuthState {
  final LoginResponseEntity loginResponse;

  const LoginSuccess(this.loginResponse);

  @override
  List<Object?> get props => [loginResponse];
}

// GetMe states
class GetMeSuccess extends AuthState {
  final DashboardUserEntity user;

  const GetMeSuccess(this.user);

  @override
  List<Object?> get props => [user];
}

// UpdateMe states
class UpdateMeSuccess extends AuthState {
  final DashboardUserEntity user;

  const UpdateMeSuccess(this.user);

  @override
  List<Object?> get props => [user];
}

// Error state
class AuthError extends AuthState {
  final String message;
  final ApiResult? apiResult;

  const AuthError(this.message, [this.apiResult]);

  @override
  List<Object?> get props => [message, apiResult];
}
