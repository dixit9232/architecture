import 'package:get/get.dart';

import '../viewmodel/signup_viewmodel.dart';
import '../../../data/repositories/auth_repository.dart';

/// Signup screen binding
/// Registers SignupViewModel and its dependencies
class SignupBinding extends Bindings {
  @override
  void dependencies() {
    // Register repository if not already registered
    Get.lazyPut<AuthRepository>(() => AuthRepository(), fenix: true);

    // Register ViewModel
    Get.lazyPut<SignupViewModel>(
      () => SignupViewModel(authRepository: Get.find<AuthRepository>()),
    );
  }
}
