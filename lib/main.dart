import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter_webview_template/routes/app_pages.dart';
import 'package:flutter_webview_template/theme/themes.dart';
import 'package:flutter_webview_template/utils/logger_utils.dart';
import 'package:flutter_webview_template/app_options.dart';

import 'core/binding.dart';
import 'core/lang/translation_service.dart';

/// Custom HTTP overrides to handle SSL certificate issues
/// WARNING: This bypasses SSL certificate validation - use only for development
/// or with trusted certificates in production
class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

/// Main entry point for the Flutter application
/// Implements proper error handling with zone-based error catching
Future<void> main() async {
  runZonedGuarded<Future<void>>(() async {
    try {
      // Ensure Flutter bindings are initialized
      WidgetsFlutterBinding.ensureInitialized();
      
      // Initialize dependencies and services
      await _initializeApp();
      
      // Set preferred device orientations
      await SystemChrome.setPreferredOrientations(
        AppOptions.supportedOrientations,
      );
      
      // Run the application
      runApp(const MyApp());
    } catch (error, stackTrace) {
      Logger.write('Failed to initialize app: $error', isError: true);
      Logger.write('Stack trace: $stackTrace', isError: true);
      // In production, you might want to show an error dialog or restart the app
    }
  }, (error, stackTrace) {
    // Global error handler for uncaught errors
    Logger.write('Uncaught error: $error', isError: true);
    Logger.write('Stack trace: $stackTrace', isError: true);
  });
}

/// Initialize app services and configurations
Future<void> _initializeApp() async {
  try {
    // Initialize dependency injection
    Binding().dependencies();
    
    // Configure HTTP overrides for SSL handling
    HttpOverrides.global = MyHttpOverrides();
    
    // Configure system UI overlay style
    await _configureSystemUI();
    
    Logger.write('App initialization completed successfully');
  } catch (error) {
    Logger.write('Error during app initialization: $error', isError: true);
    rethrow;
  }
}

/// Configure system UI overlay for consistent appearance
Future<void> _configureSystemUI() async {
  try {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.black,
        statusBarBrightness: Brightness.dark,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.black,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
    );
  } catch (error) {
    Logger.write('Failed to configure system UI: $error', isError: true);
    // Continue execution even if UI configuration fails
  }
}

/// Main application widget with restart capability
/// Implements proper state management for app restart functionality
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();

  /// Static method to restart the application from anywhere
  /// Useful for theme changes, language updates, or major state resets
  static void restartAppMethod(BuildContext context) {
    context.findAncestorStateOfType<_MyAppState>()?.restartApp();
  }
}

class _MyAppState extends State<MyApp> {
  /// Unique key for app restart functionality
  /// Changing this key forces the entire widget tree to rebuild
  Key _appKey = UniqueKey();

  /// Restart the application by creating a new unique key
  /// This effectively rebuilds the entire widget tree
  void restartApp() {
    try {
      Logger.write('Restarting application...');
      
      // Reinitialize dependencies if needed
      Binding().dependencies();
      
      setState(() {
        _appKey = UniqueKey();
      });
      
      Logger.write('Application restarted successfully');
    } catch (error) {
      Logger.write('Failed to restart app: $error', isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      // Design size for responsive scaling
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          key: _appKey,
          
          // App configuration
          title: AppOptions.appName,
          debugShowCheckedModeBanner: false,
          
          // Logging configuration
          enableLog: true, // Enable for development, disable in production
          logWriterCallback: Logger.write,
          
          // Navigation configuration
          initialRoute: AppOptions.showSplashScreen ? Routes.SPLASH : Routes.MAIN,
          defaultTransition: Transition.fadeIn,
          getPages: AppPages.routes,
          
          // Internationalization configuration
          locale: const Locale("ar"), // Default to Arabic
          fallbackLocale: TranslationService.fallbackLocale,
          translations: TranslationService(),
          
          // Theme configuration
          theme: lightTheme.copyWith(primaryColor: AppOptions.primaryColor),
          darkTheme: darkTheme.copyWith(primaryColor: AppOptions.primaryColor),
          themeMode: ThemeMode.light, // Can be made dynamic based on user preference
          
          // State management configuration
          smartManagement: SmartManagement.full,
          
          // Error handling for navigation
          unknownRoute: GetPage(
            name: '/404',
            page: () => Scaffold(
              appBar: AppBar(title: const Text('Page Not Found')),
              body: const Center(
                child: Text('The requested page was not found.'),
              ),
            ),
          ),
        );
      },
    );
  }
}
