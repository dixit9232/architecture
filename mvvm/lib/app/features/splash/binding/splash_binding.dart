import 'package:get/get.dart';

import '../viewmodel/splash_viewmodel.dart';

/// Splash screen binding
/// Registers SplashViewModel with GetX dependency injection
class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SplashViewModel>(() => SplashViewModel());
  }
}
