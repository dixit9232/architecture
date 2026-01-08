/// Route path constants
/// Centralized route path definitions
abstract class AppRoutes {
  AppRoutes._();

  // Initial route
  static const String initial = splash;

  // Auth routes
  static const String splash = '/splash';
  static const String login = '/login';
  static const String signup = '/signup';

  // Home route (placeholder for future)
  static const String home = '/home';

  // Not found route
  static const String notFound = '/404';
}
