import 'package:get/get.dart';
import '../controller/splash_controller.dart';

/// Splash module binding
/// Registers SplashController dependency
class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SplashController>(() => SplashController());
  }
}
