import 'package:get/get.dart';

import '../data/datasources/signup_datasource.dart';
import '../data/repositories/signup_repository_impl.dart';
import '../domain/repositories/signup_repository.dart';
import '../domain/usecases/signup_usecase.dart';
import '../presentation/controller/signup_controller.dart';

/// Binding for signup feature.
/// Injects all dependencies for the signup screen.
class SignupBinding extends Bindings {
  @override
  void dependencies() {
    // Data sources
    Get.lazyPut<SignupDataSource>(() => DummySignupDataSource());

    // Repositories
    Get.lazyPut<SignupRepository>(
      () => SignupRepositoryImpl(Get.find<SignupDataSource>()),
    );

    // Use cases
    Get.lazyPut<SignupUseCase>(
      () => SignupUseCase(Get.find<SignupRepository>()),
    );

    // Controllers
    Get.lazyPut<SignupController>(
      () => SignupController(signupUseCase: Get.find<SignupUseCase>()),
    );
  }
}
