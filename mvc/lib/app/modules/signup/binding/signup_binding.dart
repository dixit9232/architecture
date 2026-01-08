import 'package:get/get.dart';
import '../controller/signup_controller.dart';

/// Signup module binding
/// Registers SignupController dependency
class SignupBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SignupController>(() => SignupController());
  }
}
