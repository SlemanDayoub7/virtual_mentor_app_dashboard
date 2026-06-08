// lib/features/auth/presentation/bloc/auth_bloc.dart
import 'package:bloc/bloc.dart';
import 'package:virtual_mentor_app_dashboard/features/auth/domain/usecases/get_me_usecase.dart';
import 'package:virtual_mentor_app_dashboard/features/auth/domain/usecases/login_usecase.dart';
import 'package:virtual_mentor_app_dashboard/features/auth/domain/usecases/update_me_usecase.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase _loginUseCase;
  final GetMeUseCase _getMeUseCase;
  final UpdateMeUseCase _updateMeUseCase;

  AuthBloc({
    required LoginUseCase loginUseCase,
    required GetMeUseCase getMeUseCase,
    required UpdateMeUseCase updateMeUseCase,
  }) : _loginUseCase = loginUseCase,
       _getMeUseCase = getMeUseCase,
       _updateMeUseCase = updateMeUseCase,
       super(AuthInitial()) {
    on<LoginEvent>(_onLogin);
    on<GetMeEvent>(_onGetMe);
    on<UpdateMeEvent>(_onUpdateMe);
    on<ClearAuthStateEvent>(_onClearState);
  }

  // Handle Login
  Future<void> _onLogin(LoginEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());

    final result = await _loginUseCase(
      email: event.email,
      password: event.password,
    );

    result.when(
      success: (loginResponse) {
        emit(LoginSuccess(loginResponse));
      },
      failure: (error) {
        emit(AuthError(error.apiErrorModel.message));
      },
    );
  }

  // Handle Get Me
  Future<void> _onGetMe(GetMeEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());

    final result = await _getMeUseCase();

    result.when(
      success: (user) {
        emit(GetMeSuccess(user));
      },
      failure: (error) {
        emit(AuthError(error.apiErrorModel.message));
      },
    );
  }

  // Handle Update Me
  Future<void> _onUpdateMe(UpdateMeEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());

    final result = await _updateMeUseCase(
      firstName: event.firstName,
      lastName: event.lastName,
    );

    result.when(
      success: (user) {
        emit(UpdateMeSuccess(user));
      },
      failure: (error) {
        emit(AuthError(error.apiErrorModel.message));
      },
    );
  }

  // Handle Clear State
  void _onClearState(ClearAuthStateEvent event, Emitter<AuthState> emit) {
    emit(AuthInitial());
  }
}
