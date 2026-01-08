import 'package:get/get.dart';

import '../data/repositories/auth_repository.dart';

/// Global bindings for app-wide dependencies
/// These are registered once at app startup
class AppBindings extends Bindings {
  @override
  void dependencies() {
    // Register global repositories
    Get.lazyPut<AuthRepository>(() => AuthRepository(), fenix: true);

    // Register global services
    // Get.lazyPut<AnalyticsService>(() => AnalyticsService(), fenix: true);
    // Get.lazyPut<StorageService>(() => StorageService(), fenix: true);
  }
}
