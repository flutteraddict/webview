import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../utils/logger_utils.dart';

/// Main controller for application-level state and services
/// Handles package information, app lifecycle, and global operations
class MainController extends GetxController {
  /// Reactive package information
  Rx<PackageInfo?> packageInfo = Rx<PackageInfo?>(null);
  
  /// Reactive app version string
  RxString appVersion = RxString('');
  
  /// Reactive build number string
  RxString buildNumber = RxString('');
  
  /// Reactive app name
  RxString appName = RxString('');

  @override
  void onInit() {
    super.onInit();
    _initializePackageInfo();
    Logger.write('MainController initialized');
  }
  
  @override
  void onClose() {
    Logger.write('MainController disposed');
    super.onClose();
  }
  
  /// Initialize package information from platform
  Future<void> _initializePackageInfo() async {
    try {
      final info = await PackageInfo.fromPlatform();
      packageInfo.value = info;
      
      // Update reactive strings for easier access
      appVersion.value = info.version;
      buildNumber.value = info.buildNumber;
      appName.value = info.appName;
      
      Logger.write('Package info initialized: ${info.appName} v${info.version} (${info.buildNumber})');
    } catch (error) {
      Logger.write('Failed to initialize package info: $error', isError: true);
      // Set default values in case of error
      appVersion.value = '1.0.0';
      buildNumber.value = '1';
      appName.value = 'WebView App';
    }
  }
  
  /// Get formatted version string
  String get formattedVersion {
    if (packageInfo.value == null) {
      return '${appVersion.value} (${buildNumber.value})';
    }
    return '${packageInfo.value!.version} (${packageInfo.value!.buildNumber})';
  }
  
  /// Check if this is a debug build
  bool get isDebugBuild {
    try {
      // Simple heuristic: debug builds often have build numbers like 1.0.0+1
      return buildNumber.value.isEmpty || 
             buildNumber.value == '1' || 
             appVersion.value.contains('beta') ||
             appVersion.value.contains('alpha');
    } catch (error) {
      Logger.write('Error checking debug build: $error', isError: true);
      return true; // Assume debug build on error
    }
  }
  
  /// Refresh package information
  Future<void> refreshPackageInfo() async {
    await _initializePackageInfo();
  }
}
