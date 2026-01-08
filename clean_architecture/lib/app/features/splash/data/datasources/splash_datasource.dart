import '../models/splash_status_model.dart';

/// Abstract data source for splash-related operations.
abstract class SplashDataSource {
  /// Simulates app initialization.
  Future<SplashStatusModel> initializeApp();

  /// Creates a countdown timer stream.
  Stream<int> getTimerStream({required int durationSeconds});

  /// Checks if user is authenticated (from local storage).
  Future<bool> isAuthenticated();
}

/// Dummy implementation of splash data source for development.
class DummySplashDataSource implements SplashDataSource {
  @override
  Future<SplashStatusModel> initializeApp() async {
    // Simulate initialization delay (loading configs, caches, etc.)
    await Future.delayed(const Duration(milliseconds: 500));

    // Simulate checking authentication status
    final isAuthenticated = await this.isAuthenticated();

    return SplashStatusModel(
      isInitialized: true,
      isAuthenticated: isAuthenticated,
    );
  }

  @override
  Stream<int> getTimerStream({required int durationSeconds}) async* {
    // Emit countdown values
    for (int i = durationSeconds; i >= 0; i--) {
      yield i;
      if (i > 0) {
        await Future.delayed(const Duration(seconds: 1));
      }
    }
  }

  @override
  Future<bool> isAuthenticated() async {
    // Simulate checking local storage for auth token
    await Future.delayed(const Duration(milliseconds: 200));
    // Return false by default (user not logged in)
    return false;
  }
}
