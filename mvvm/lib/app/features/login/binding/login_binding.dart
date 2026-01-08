import 'package:get/get.dart';

import '../viewmodel/login_viewmodel.dart';
import '../../../data/repositories/auth_repository.dart';

/// Login screen binding
/// Registers LoginViewModel and its dependencies
class LoginBinding extends Bindings {
  @override
  void dependencies() {
    // Register repository if not already registered
    Get.lazyPut<AuthRepository>(() => AuthRepository(), fenix: true);

    // Register ViewModel
    Get.lazyPut<LoginViewModel>(
      () => LoginViewModel(authRepository: Get.find<AuthRepository>()),
    );
  }
}
