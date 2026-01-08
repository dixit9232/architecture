import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import 'app/routes/app_pages.dart';
import 'app/shared/styles/app_theme.dart';
import 'app/shared/strings/app_strings.dart';
import 'config/app_config.dart';

/// Application configuration instance.
/// Change this to switch between environments.
final AppConfig appConfig = AppConfig.development();

void main() async {
  // Ensure Flutter bindings are initialized
  WidgetsFlutterBinding.ensureInitialized();

  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  // Run the app
  runApp(const CleanArchitectureApp());
}

/// Root application widget.
class CleanArchitectureApp extends StatelessWidget {
  const CleanArchitectureApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      // App configuration
      title: AppStrings.appName,
      debugShowCheckedModeBanner: appConfig.isDevelopment,

      // Theme configuration
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,

      // Routing configuration
      initialRoute: AppPages.initial,
      getPages: AppPages.pages,
      unknownRoute: AppPages.unknownRoute,

      // Default transition
      defaultTransition: Transition.fade,
      transitionDuration: const Duration(milliseconds: 300),

      // Locale configuration (placeholder for future localization)
      locale: const Locale('en', 'US'),
      fallbackLocale: const Locale('en', 'US'),

      // Enable GetX logging in development
      enableLog: appConfig.enableLogging,

      // Builder for global configurations
      builder: (context, child) {
        return MediaQuery(
          // Prevent system font scaling from affecting the app
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.noScaling),
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}
