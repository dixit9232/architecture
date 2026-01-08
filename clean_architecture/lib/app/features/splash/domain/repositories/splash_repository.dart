import 'dart:async';

import '../../../../core/result/result.dart';
import '../entities/splash_status.dart';

/// Abstract repository defining splash-related operations contract.
/// Implemented in data layer.
abstract class SplashRepository {
  /// Initializes the application and returns initialization status.
  Future<Result<SplashStatus>> initializeApp();

  /// Creates a stream that emits after the splash duration.
  Stream<int> getSplashTimerStream({required int durationSeconds});

  /// Checks if user is authenticated.
  Future<Result<bool>> checkAuthentication();
}
