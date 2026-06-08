import 'package:virtual_mentor_app_dashboard/features/users/data/models/users_query_params.dart';

abstract class UsersEvent {}

/// Initial load or reload with new filters
class LoadUsersEvent extends UsersEvent {
  final UsersQueryParams params;
  LoadUsersEvent({UsersQueryParams? params})
    : params = params ?? const UsersQueryParams();
}

/// Change offset/page (server-side pagination)
class ChangePageEvent extends UsersEvent {
  final int offset;
  ChangePageEvent(this.offset);
}

/// Update search query (resets offset to 0)
class SearchUsersEvent extends UsersEvent {
  final String query;
  SearchUsersEvent(this.query);
}

/// Update gender filter
class FilterByGenderEvent extends UsersEvent {
  final String? gender; // 'M', 'F', or null to clear
  FilterByGenderEvent(this.gender);
}
