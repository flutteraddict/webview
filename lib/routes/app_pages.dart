import 'package:get/get.dart';
import 'package:flutter_webview_template/app_options.dart';

import '../features/main/main_binding.dart';
import '../features/main/main_page.dart';
import '../features/onboard/splash/splash_binding.dart';
import '../features/onboard/splash/splash_page.dart';
import '../features/webview/webview_binding.dart';
import '../features/webview/webview_page.dart';

part 'app_routes.dart';

class AppPages {
  static const INITIAL = Routes.SPLASH;

  static final List<GetPage> routes = [
    // Core Routes
    GetPage(
      name: Routes.SPLASH,
      page: () => SplashPage(),
      bindings: [SplashBinding(), MainBinding()],
    ),
    GetPage(
      name: Routes.MAIN,
      page: () => MainPage(),
      bindings: [MainBinding()],
    ),
    GetPage(
      name: Routes.WEBVIEW,
      page: () => WebviewPage(),
      binding: WebviewBinding(),
    ),

    // Dynamic Routes from AppOptions
    ...AppOptions.routes.map((route) {
      return GetPage(
        name: route.name,
        page: () => WebviewPage(url: route.webUrl, title: route.title),
        binding: WebviewBinding(),
      );
    }).toList(),
  ];
}
