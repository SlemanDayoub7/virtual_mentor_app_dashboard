import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:virtual_mentor_app_dashboard/features/users/data/models/users_query_params.dart';
import 'package:virtual_mentor_app_dashboard/features/users/domain/usecases/get_users_usecase.dart';

import 'users_event.dart';
import 'users_state.dart';

class UsersBloc extends Bloc<UsersEvent, UsersState> {
  final GetUsersUseCase getUsersUseCase;

  UsersBloc({required this.getUsersUseCase}) : super(UsersInitial()) {
    on<LoadUsersEvent>(_onLoad);
    on<ChangePageEvent>(_onChangePage);
    on<SearchUsersEvent>(_onSearch);
    on<FilterByGenderEvent>(_onFilterGender);
  }

  Future<void> _onLoad(LoadUsersEvent event, Emitter<UsersState> emit) async {
    emit(UsersLoading());
    await _fetchAndEmit(event.params, emit);
  }

  Future<void> _onChangePage(
    ChangePageEvent event,
    Emitter<UsersState> emit,
  ) async {
    if (state is! UsersLoaded) return;
    final current = state as UsersLoaded;
    final newParams = current.params.copyWith(offset: event.offset);
    emit(UsersLoading());
    await _fetchAndEmit(newParams, emit);
  }

  Future<void> _onSearch(
    SearchUsersEvent event,
    Emitter<UsersState> emit,
  ) async {
    final currentParams = state is UsersLoaded
        ? (state as UsersLoaded).params
        : const UsersQueryParams();
    final newParams = currentParams.copyWith(search: event.query, offset: 0);
    emit(UsersLoading());
    await _fetchAndEmit(newParams, emit);
  }

  Future<void> _onFilterGender(
    FilterByGenderEvent event,
    Emitter<UsersState> emit,
  ) async {
    final currentParams = state is UsersLoaded
        ? (state as UsersLoaded).params
        : const UsersQueryParams();
    final newParams = currentParams.copyWith(gender: event.gender, offset: 0);
    emit(UsersLoading());
    await _fetchAndEmit(newParams, emit);
  }

  Future<void> _fetchAndEmit(
    UsersQueryParams params,
    Emitter<UsersState> emit,
  ) async {
    final result = await getUsersUseCase(params);

    result.when(
      success: (paginated) => emit(
        UsersLoaded(
          users: paginated.results,
          totalCount: paginated.count,
          hasNext: paginated.hasNext,
          hasPrevious: paginated.hasPrevious,
          params: params,
        ),
      ),
      failure: (error) => emit(UsersError(error.apiErrorModel.message)),
    );
  }
}
