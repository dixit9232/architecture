/// Centralized route definitions
/// All route paths are defined here for consistency
abstract class AppRoutes {
  AppRoutes._();

  // Initial route
  static const String initial = splash;

  // Auth routes
  static const String splash = '/splash';
  static const String login = '/login';
  static const String signup = '/signup';

  // Main routes (for future expansion)
  static const String home = '/home';
  static const String profile = '/profile';
  static const String settings = '/settings';

  // Error routes
  static const String notFound = '/404';
}
