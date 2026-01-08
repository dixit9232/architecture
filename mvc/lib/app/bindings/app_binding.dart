import 'package:get/get.dart';
import '../data/repositories/auth_repository.dart';
import '../data/providers/auth_provider.dart';

/// Initial application bindings
/// Registers global dependencies
class AppBinding extends Bindings {
  @override
  void dependencies() {
    // Register providers
    Get.lazyPut<AuthProvider>(() => AuthProvider(), fenix: true);

    // Register repositories
    Get.lazyPut<AuthRepository>(
      () => AuthRepositoryImpl(authProvider: Get.find<AuthProvider>()),
      fenix: true,
    );
  }
}
