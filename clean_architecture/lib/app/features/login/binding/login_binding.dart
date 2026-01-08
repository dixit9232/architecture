import 'package:get/get.dart';

import '../data/datasources/login_datasource.dart';
import '../data/repositories/login_repository_impl.dart';
import '../domain/repositories/login_repository.dart';
import '../domain/usecases/login_usecase.dart';
import '../presentation/controller/login_controller.dart';

/// Binding for login feature.
/// Injects all dependencies for the login screen.
class LoginBinding extends Bindings {
  @override
  void dependencies() {
    // Data sources
    Get.lazyPut<LoginDataSource>(() => DummyLoginDataSource());

    // Repositories
    Get.lazyPut<LoginRepository>(
      () => LoginRepositoryImpl(Get.find<LoginDataSource>()),
    );

    // Use cases
    Get.lazyPut<LoginUseCase>(() => LoginUseCase(Get.find<LoginRepository>()));

    // Controllers
    Get.lazyPut<LoginController>(
      () => LoginController(loginUseCase: Get.find<LoginUseCase>()),
    );
  }
}
