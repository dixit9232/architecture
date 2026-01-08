/// App route names.
/// Centralized route definitions for web-compatible navigation.
abstract class AppRoutes {
  AppRoutes._();

  // Initial route
  static const String initial = splash;

  // Auth routes
  static const String splash = '/splash';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String forgotPassword = '/forgot-password';

  // Main routes (placeholders for future features)
  static const String home = '/home';
  static const String profile = '/profile';
  static const String settings = '/settings';

  // Unknown route
  static const String notFound = '/404';
}
