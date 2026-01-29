import 'package:get/get.dart';

/// WebView state management class
/// Handles reactive state variables for WebView operations
class WebviewState {
  /// Reactive boolean to track WebView loading state
  /// true when WebView is loading content, false when complete
  RxBool isWebLoading = RxBool(false);
  
  /// Reactive string to track current URL being loaded
  RxString currentUrl = RxString('');
  
  /// Reactive string to track page title
  RxString pageTitle = RxString('');
  
  /// Reactive boolean to track error state
  RxBool hasError = RxBool(false);
  
  /// Reactive string to track error message
  RxString errorMessage = RxString('');

  /// Constructor initializes default state values
  WebviewState() {
    // Initialize with default values
    isWebLoading.value = false;
    currentUrl.value = '';
    pageTitle.value = '';
    hasError.value = false;
    errorMessage.value = '';
  }
  
  /// Reset all state to default values
  void reset() {
    isWebLoading.value = false;
    currentUrl.value = '';
    pageTitle.value = '';
    hasError.value = false;
    errorMessage.value = '';
  }
  
  /// Set loading state
  void setLoading(bool loading) {
    isWebLoading.value = loading;
    if (loading) {
      hasError.value = false;
      errorMessage.value = '';
    }
  }
  
  /// Set error state with message
  void setError(String message) {
    hasError.value = true;
    errorMessage.value = message;
    isWebLoading.value = false;
  }
  
  /// Clear error state
  void clearError() {
    hasError.value = false;
    errorMessage.value = '';
  }
}
