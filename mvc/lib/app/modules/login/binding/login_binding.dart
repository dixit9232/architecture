import 'package:get/get.dart';
import '../controller/login_controller.dart';

/// Login module binding
/// Registers LoginController dependency
class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginController>(() => LoginController());
  }
}
