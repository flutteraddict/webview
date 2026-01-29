# Flutter WebView Template

A highly optimized, production-ready Flutter WebView template with comprehensive error handling, performance optimizations, and robust state management.

## 🚀 Features

### Core Functionality
- **WebView Integration**: Seamless web content display with `webview_flutter`
- **Error Handling**: Comprehensive error recovery and user-friendly error messages
- **Performance Optimized**: Loading timeouts, memory management, and efficient state updates
- **Multi-language Support**: Arabic locale with custom fonts
- **Responsive Design**: Adaptive UI with `flutter_screenutil`

### Advanced Features
- **Navigation Security**: Optional domain whitelist for safe browsing
- **URL Validation**: Prevents loading of malformed URLs
- **Loading States**: Visual feedback during page loads
- **Retry Mechanism**: Built-in retry functionality for failed loads
- **External URL Handling**: Launch external links in browser
- **JavaScript Communication**: Bidirectional JavaScript channel support

### Development Features
- **Structured Logging**: Comprehensive logging system with multiple levels
- **State Management**: Reactive state management with GetX
- **Dependency Injection**: Clean architecture with proper DI
- **Error Boundaries**: Prevents app crashes from component failures

## 📱 Requirements

- **Flutter**: ^3.6.1
- **Dart**: ^3.6.1
- **Platform Support**: Android, iOS, Web, Windows, macOS, Linux

## 🛠️ Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd flutter_webview_template
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## 📁 Project Structure

```
lib/
├── app_options.dart              # App configuration and routes
├── main.dart                     # App entry point with error handling
├── core/                         # Core functionality
│   ├── binding.dart              # Dependency injection setup
│   ├── lang/                     # Internationalization
│   ├── networking/               # Network controllers
│   └── ui/                       # Shared UI components
├── features/                     # Feature modules
│   ├── main/                     # Main screen
│   ├── more/                     # More options screen
│   ├── onboard/                  # Onboarding screens
│   └── webview/                  # WebView functionality
│       ├── webview_page.dart     # WebView UI
│       ├── webview_controller.dart # WebView controller
│       └── webview_state.dart    # WebView state management
├── routes/                       # Navigation configuration
├── theme/                        # App theming
├── utils/                        # Utility functions
└── gen/                          # Generated assets
```

## ⚙️ Configuration

### App Options (`lib/app_options.dart`)

Configure your app settings in the `AppOptions` class:

```dart
class AppOptions {
  // App Identity
  static const String appName = "My WebView App";
  static const bool showSplashScreen = true;

  // Theme
  static const Color primaryColor = Color(0xFF6200EE);
  static const Color accentColor = Color(0xFF03DAC6);

  // Features
  static const bool enableBottomNav = true;
  static const bool enableMoreScreen = true;

  // Routes Configuration
  static const List<AppRoute> routes = [
    AppRoute(
      name: '/home',
      title: 'Home',
      webUrl: 'https://flutter.dev',
    ),
    // Add more routes...
  ];
}
```

### WebView Security

Configure domain restrictions for enhanced security:

```dart
class WebviewController extends GetxController {
  // Add allowed domains for security
  final List<String> allowedDomains = [
    'flutter.dev',
    'example.com',
  ];
}
```

## 🔧 Customization Guide

### Adding New Routes

1. **Define route in `AppOptions.routes`**
   ```dart
   AppRoute(
     name: '/new-page',
     title: 'New Page',
     webUrl: 'https://example.com/new-page',
   )
   ```

2. **Add to bottom navigation (optional)**
   ```dart
   static List<BottomNavItem> bottomNavItems = [
     // ... existing items
     BottomNavItem(
       title: 'New Page',
       iconPath: Assets.svg.icNew,
       routeName: '/new-page',
     ),
   ];
   ```

### Customizing WebView Behavior

Extend the `WebviewController` for custom behavior:

```dart
class CustomWebviewController extends WebviewController {
  @override
  bool shouldNavigate(String url) {
    // Custom navigation logic
    if (url.contains('blocked-site.com')) {
      return false;
    }
    return super.shouldNavigate(url);
  }
}
```

### Theme Customization

Modify themes in `lib/theme/themes.dart`:

```dart
ThemeData buildLightTheme() {
  // Customize light theme
  return base.copyWith(
    primaryColor: customColor,
    // Add custom theme properties
  );
}
```

## 🐛 Error Handling

### Global Error Handling

The app includes comprehensive error handling:

- **Zone-based error catching** in `main.dart`
- **WebView error recovery** with retry functionality
- **Graceful degradation** when components fail
- **User-friendly error messages** with actionable feedback

### Logging System

Use the structured logging system:

```dart
// Info logging
Logger.info('User navigated to home page');

// Error logging
Logger.error('Failed to load page', exception);

// Warning logging
Logger.warning('Slow network detected');

// Debug logging (only in debug mode)
Logger.debug('WebView state updated');
```

## 🚀 Performance Optimizations

### Implemented Optimizations

1. **Memory Management**
   - Proper controller disposal
   - Timer cleanup to prevent memory leaks
   - Efficient state management

2. **Loading Performance**
   - 30-second loading timeout
   - Progressive loading indicators
   - Resource error handling

3. **UI Performance**
   - Reactive state updates
   - Minimal unnecessary rebuilds
   - Efficient widget composition

### Performance Monitoring

Monitor performance using the built-in logging:

```dart
// Enable debug logging to monitor performance
Logger.debug('Page load time: ${stopwatch.elapsedMilliseconds}ms');
```

## 🔒 Security Considerations

### SSL Certificate Handling

The app includes SSL certificate override for development:

```dart
class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback = (cert, host, port) => true;
  }
}
```

⚠️ **Warning**: This bypasses SSL validation. Remove or modify for production use.

### Navigation Security

Implement domain whitelisting:

```dart
final List<String> allowedDomains = [
  'trusted-domain.com',
  'api.example.com',
];
```



## 🐛 Troubleshooting

### Common Issues

1. **WebView not loading**
   - Check URL format and validity
   - Verify network connectivity
   - Review error logs

2. **Build errors**
   - Run `flutter clean` and `flutter pub get`
   - Check Flutter version compatibility
   - Review dependency conflicts

3. **Performance issues**
   - Monitor memory usage
   - Check for memory leaks in controllers
   - Optimize widget rebuilds

