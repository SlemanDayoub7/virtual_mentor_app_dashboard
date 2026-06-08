// lib/features/auth/presentation/bloc/auth_event.dart
import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

// Login event
class LoginEvent extends AuthEvent {
  final String email;
  final String password;

  const LoginEvent({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}

// Get current user event
class GetMeEvent extends AuthEvent {}

// Update user event
class UpdateMeEvent extends AuthEvent {
  final String? firstName;
  final String? lastName;

  const UpdateMeEvent({this.firstName, this.lastName});

  @override
  List<Object?> get props => [firstName, lastName];
}

// Clear auth state (for logout)
class ClearAuthStateEvent extends AuthEvent {}
