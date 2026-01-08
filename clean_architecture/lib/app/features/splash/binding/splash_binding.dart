import 'package:get/get.dart';

import '../data/datasources/splash_datasource.dart';
import '../data/repositories/splash_repository_impl.dart';
import '../domain/repositories/splash_repository.dart';
import '../domain/usecases/usecases.dart';
import '../presentation/controller/splash_controller.dart';

/// Binding for splash feature.
/// Injects all dependencies for the splash screen.
class SplashBinding extends Bindings {
  @override
  void dependencies() {
    // Data sources
    Get.lazyPut<SplashDataSource>(() => DummySplashDataSource());

    // Repositories
    Get.lazyPut<SplashRepository>(
      () => SplashRepositoryImpl(Get.find<SplashDataSource>()),
    );

    // Use cases
    Get.lazyPut<InitializeAppUseCase>(
      () => InitializeAppUseCase(Get.find<SplashRepository>()),
    );
    Get.lazyPut<GetSplashTimerUseCase>(
      () => GetSplashTimerUseCase(Get.find<SplashRepository>()),
    );

    // Controllers
    Get.lazyPut<SplashController>(
      () => SplashController(
        initializeAppUseCase: Get.find<InitializeAppUseCase>(),
        getSplashTimerUseCase: Get.find<GetSplashTimerUseCase>(),
      ),
    );
  }
}
