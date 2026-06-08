class ApiConstants {
  ApiConstants._();

  static const String baseUrl =
      'https://danita-astrometric-avengingly.ngrok-free.dev';

  // ─── Dashboard Endpoints ──────────────────────────────────
  static const String dashboardLogin = '/dashboard/auth/login/';
  static const String dashboardMe = '/dashboard/users/me/';

  static const String getUsers = '';
  static const String updateUser = '';
  static const String deleteUser = '';
  static const String createEditorAccount = '';
  static const String getUserDetail = '';
  static const String getSubjects = '';

  // Timeouts
  static const int connectTimeout = 30; // seconds
  static const int receiveTimeout = 30;
  static const int sendTimeout = 30;
}

class ApiErrors {
  ApiErrors._();

  static const String noContent = 'No content';
  static const String badRequestError = 'Bad request error';
  static const String unauthorizedError = 'Unauthorized error';
  static const String forbiddenError = 'Forbidden error';
  static const String internalServerError = 'Internal server error';
  static const String notFoundError = 'Not found error';
  static const String timeoutError = 'Timeout error';
  static const String defaultError = 'Something went wrong';
  static const String cacheError = 'Cache error';
  static const String noInternetError = 'No internet connection';
}
