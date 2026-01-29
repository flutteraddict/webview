import 'package:flutter/services.dart';

import 'gen/assets.gen.dart';

enum AppRouteType {
  web,
  // Add other types if needed in the future, e.g., native
}

class AppRoute {
  final String name; // e.g., '/home', '/about'
  final String webUrl; // The URL to load in WebView
  final AppRouteType type;
  final String title;

  const AppRoute({
    required this.name,
    required this.webUrl,
    required this.title,
    this.type = AppRouteType.web,
  });
}

class BottomNavItem {
  final String title;
  final String iconPath; // Path to SVG or image asset
  final String routeName; // The route to navigate to when tapped

  const BottomNavItem({
    required this.title,
    required this.iconPath,
    required this.routeName,
  });
}

class MoreScreenItem {
  final String title;
  final String? iconPath;
  final String routeName;
  final bool isExternal; // If true, launch in external browser

  const MoreScreenItem({
    required this.title,
    required this.routeName,
    this.iconPath,
    this.isExternal = false,
  });
}

class AppOptions {
  // App Identity
  static const String appName = "My Webview App";
  static const bool showSplashScreen = true;

  // Theme
  static const Color primaryColor = Color(0xFF6200EE);
  static const Color accentColor = Color(0xFF03DAC6);

  // Features
  static const bool enableBottomNav = true;
  static const bool enableMoreScreen = true;

  // App Orientation
  static const List<DeviceOrientation> supportedOrientations = [
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ];

  // Routes Configuration
  static const String initialRoute = '/home';

  static const List<AppRoute> routes = [
    AppRoute(
      name: '/home',
      title: 'Home',
      webUrl: 'https://flutter.dev',
    ),
    AppRoute(
      name: '/about',
      title: 'About Us',
      webUrl: 'https://flutter.dev/community',
    ),
    AppRoute(
      name: '/contact',
      title: 'Contact',
      webUrl: 'https://flutter.dev/contact',
    ),
  ];

  // Bottom Navigation Configuration
  // Ensure these routes exist in the `routes` list above
  static List<BottomNavItem> bottomNavItems = [
    BottomNavItem(
      title: 'Home',
      iconPath:
          Assets.svg.icHome, // Ensure these assets exist or use generic ones
      routeName: '/home',
    ),
    BottomNavItem(
      title: 'About',
      iconPath: Assets.svg.icMore, // Placeholder
      routeName: '/about',
    ),
    BottomNavItem(
      title: 'More',
      iconPath: Assets.svg.icMore,
      routeName: '/more', // Special route for More screen
    ),
  ];

  // More Screen Configuration
  static const List<MoreScreenItem> moreScreenItems = [
    MoreScreenItem(
      title: 'Contact Us',
      routeName: '/contact',
    ),
    MoreScreenItem(
      title: 'External Link',
      routeName: 'https://google.com',
      isExternal: true,
    ),
  ];
}
