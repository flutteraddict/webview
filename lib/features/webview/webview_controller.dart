import 'dart:async';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../utils/logger_utils.dart';
import 'webview_state.dart';

/// Controller for managing WebView operations and state
/// Handles WebView lifecycle, error handling, and user interactions
class WebviewController extends GetxController {
  final WebviewState state = WebviewState();
  
  /// List of allowed domains for security (optional)
  final List<String> allowedDomains = [];
  
  /// Timeout duration for page loading
  static const Duration loadingTimeout = Duration(seconds: 30);
  
  Timer? _loadingTimer;
  
  @override
  void onInit() {
    super.onInit();
    Logger.write('WebviewController initialized');
  }
  
  @override
  void onClose() {
    _loadingTimer?.cancel();
    super.onClose();
    Logger.write('WebviewController disposed');
  }
  
  /// Handle WebView page start event
  void onPageStarted(String url) {
    try {
      state.setLoading(true);
      state.currentUrl.value = url;
      state.clearError();
      
      // Set loading timeout
      _loadingTimer?.cancel();
      _loadingTimer = Timer(loadingTimeout, () {
        if (state.isWebLoading.value) {
          state.setError('Page loading timeout. Please check your connection.');
        }
      });
      
      Logger.write('Page started loading: $url');
    } catch (error) {
      Logger.write('Error in onPageStarted: $error', isError: true);
      state.setError('Failed to start loading page');
    }
  }
  
  /// Handle WebView page finish event
  void onPageFinished(String url) {
    try {
      _loadingTimer?.cancel();
      state.setLoading(false);
      state.currentUrl.value = url;
      
      Logger.write('Page finished loading: $url');
    } catch (error) {
      Logger.write('Error in onPageFinished: $error', isError: true);
      state.setError('Failed to finish loading page');
    }
  }
  
  /// Handle WebView resource errors
  void onWebResourceError(dynamic error) {
    try {
      _loadingTimer?.cancel();
      
      String errorMessage = 'Unknown error occurred';
      if (error is Map) {
        errorMessage = error['description']?.toString() ?? errorMessage;
      } else if (error.toString().isNotEmpty) {
        errorMessage = error.toString();
      }
      
      state.setError(errorMessage);
      Logger.write('WebView resource error: $errorMessage', isError: true);
    } catch (e) {
      Logger.write('Error handling WebView error: $e', isError: true);
      state.setError('Failed to handle WebView error');
    }
  }
  
  /// Handle navigation requests with security checks
  bool shouldNavigate(String url) {
    try {
      // Allow navigation if no domain restrictions are set
      if (allowedDomains.isEmpty) {
        return true;
      }
      
      final uri = Uri.parse(url);
      return allowedDomains.any((domain) => uri.host.contains(domain));
    } catch (error) {
      Logger.write('Error checking navigation: $error', isError: true);
      return true; // Allow navigation on error to avoid blocking legitimate content
    }
  }
  
  /// Launch external URL in browser
  Future<void> launchExternalUrl(String url) async {
    try {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(
          uri,
          mode: LaunchMode.externalApplication,
        );
        Logger.write('Launched external URL: $url');
      } else {
        state.setError('Could not launch external URL');
      }
    } catch (error) {
      Logger.write('Error launching external URL: $error', isError: true);
      state.setError('Failed to launch external link');
    }
  }
  
  /// Handle URL changes
  void onUrlChange(String? url) {
    try {
      if (url != null) {
        state.currentUrl.value = url;
        Logger.write('URL changed to: $url');
      }
    } catch (error) {
      Logger.write('Error handling URL change: $error', isError: true);
    }
  }
  
  /// Handle page progress updates
  void onProgress(int progress) {
    try {
      // Progress can be used for progress indicators if needed
      if (progress % 20 == 0) { // Log every 20% to reduce noise
        Logger.write('Loading progress: $progress%');
      }
    } catch (error) {
      Logger.write('Error handling progress: $error', isError: true);
    }
  }
  
  /// Retry loading the current URL
  void retryLoading() {
    try {
      if (state.currentUrl.value.isNotEmpty) {
        state.clearError();
        // The actual retry should be handled by the WebView widget
        Logger.write('Retrying load for: ${state.currentUrl.value}');
      }
    } catch (error) {
      Logger.write('Error retrying load: $error', isError: true);
    }
  }
}
