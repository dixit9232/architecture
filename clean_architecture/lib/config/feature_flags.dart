/// Feature flags for toggling features.
class FeatureFlags {
  FeatureFlags._();

  // Authentication features
  static const bool enableSocialLogin = false;
  static const bool enableBiometricAuth = false;
  static const bool enableRememberMe = true;
  static const bool enableForgotPassword = true;

  // App features
  static const bool enableDarkMode = false;
  static const bool enableNotifications = false;
  static const bool enableAnalytics = false;
  static const bool enableCrashReporting = false;

  // Debug features
  static const bool enableDebugBanner = true;
  static const bool enablePerformanceOverlay = false;
  static const bool enableNetworkLogging = true;

  // Dummy API features
  static const bool useDummyApi = true;
  static const Duration dummyApiDelay = Duration(seconds: 2);
  static const bool simulateNetworkErrors = false;
  static const double networkErrorRate = 0.1; // 10% error rate when enabled
}
