part of 'app_pages.dart';

abstract class Routes {
  static const SPLASH = '/splash';
  static const MAIN = '/main';
  static const WEBVIEW = '/webview';

  // Dynamic routes should be accessed via AppOptions or string literals if needed.
  // We keep the constants that are used in AppOptions for convenience if they match.
  static const HOME = '/home';
  static const ABOUT = '/about';
  static const CONTACT = '/contact';
}
