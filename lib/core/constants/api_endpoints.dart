class ApiEndpoints {
  const ApiEndpoints._();

  // ---- Auth ----------------------------------------------------------------
  static const String login = '/login';
  static const String register = '/register';

  // ---- Users ---------------------------------------------------------------
  static const String users = '/users';

  static String user(String id) => '/users/$id';
}
