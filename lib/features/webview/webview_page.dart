import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../core/ui/loading_widget.dart';
import '../../routes/arguments.dart';
import '../../utils/logger_utils.dart';
import 'webview_controller.dart';

/// WebView page widget for displaying web content
/// Supports URL parameters, error handling, and loading states
class WebviewPage extends StatefulWidget {
  /// URL to load in the WebView
  final String? url;
  
  /// Title for the app bar
  final String? title;

  const WebviewPage({
    super.key, 
    this.url, 
    this.title
  });

  @override
  State<WebviewPage> createState() => _WebviewPageState();
}

class _WebviewPageState extends State<WebviewPage> {
  late final WebviewController _controller;
  late final WebViewController _webViewController;
  
  @override
  void initState() {
    super.initState();
    _initializeWebView();
  }
  
  /// Initialize WebView controller and configuration
  void _initializeWebView() {
    try {
      // Get controller instance
      _controller = Get.find<WebviewController>();
      
      // Create WebView controller with platform-specific parameters
      final params = const PlatformWebViewControllerCreationParams();
      _webViewController = WebViewController.fromPlatformCreationParams(params);
      
      // Configure WebView settings
      _configureWebView();
      
      Logger.write('WebView initialized successfully');
    } catch (error) {
      Logger.write('Failed to initialize WebView: $error', isError: true);
      _controller.state.setError('Failed to initialize WebView');
    }
  }
  
  /// Configure WebView settings and navigation delegate
  void _configureWebView() {
    try {
      // Get the URL to load
      final loadUrl = _getLoadUrl();
      
      // Validate URL before loading
      if (!_isValidUrl(loadUrl)) {
        _controller.state.setError('Invalid URL provided');
        return;
      }
      
      _webViewController
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setBackgroundColor(const Color(0x00000000))
        ..setNavigationDelegate(
          NavigationDelegate(
            onProgress: _controller.onProgress,
            onPageStarted: _controller.onPageStarted,
            onPageFinished: _controller.onPageFinished,
            onWebResourceError: _controller.onWebResourceError,
            onNavigationRequest: _handleNavigationRequest,
            onUrlChange: (UrlChange change) => _controller.onUrlChange(change.url),
            onHttpAuthRequest: _handleHttpAuthRequest,
          ),
        )
        ..addJavaScriptChannel(
          'Toaster',
          onMessageReceived: _handleJavaScriptMessage,
        )
        ..loadRequest(Uri.parse(loadUrl));
        
      Logger.write('WebView configured with URL: $loadUrl');
    } catch (error) {
      Logger.write('Failed to configure WebView: $error', isError: true);
      _controller.state.setError('Failed to configure WebView');
    }
  }
  
  /// Get the URL to load from widget parameters or route arguments
  String _getLoadUrl() {
    return widget.url ?? 
           Get.arguments?[MyArguments.URL] ?? 
           'about:blank'; // Default to blank page
  }
  
  /// Get the title for the app bar
  String _getTitle() {
    return widget.title ?? 
           Get.arguments?[MyArguments.TITLE] ?? 
           'WebView';
  }
  
  /// Validate URL format
  bool _isValidUrl(String url) {
    try {
      if (url.isEmpty) return false;
      final uri = Uri.parse(url);
      return uri.hasScheme || url.startsWith('about:');
    } catch (error) {
      Logger.write('Invalid URL format: $url', isError: true);
      return false;
    }
  }
  
  /// Handle navigation requests with security checks
  NavigationDecision _handleNavigationRequest(NavigationRequest request) {
    try {
      // Allow navigation if controller approves
      if (_controller.shouldNavigate(request.url)) {
        Logger.write('Navigating to: ${request.url}');
        return NavigationDecision.navigate;
      } else {
        Logger.write('Blocked navigation to: ${request.url}');
        return NavigationDecision.prevent;
      }
    } catch (error) {
      Logger.write('Error handling navigation request: $error', isError: true);
      return NavigationDecision.navigate; // Allow on error to avoid blocking
    }
  }
  
  /// Handle HTTP authentication requests
  void _handleHttpAuthRequest(HttpAuthRequest request) {
    try {
      // For now, cancel all auth requests
      // In a real app, you might want to show a dialog for credentials
      Logger.write('HTTP auth request for: ${request.host}');
      // request.cancel(); // Uncomment to cancel auth requests
    } catch (error) {
      Logger.write('Error handling HTTP auth request: $error', isError: true);
    }
  }
  
  /// Handle JavaScript messages from WebView
  void _handleJavaScriptMessage(JavaScriptMessage message) {
    try {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(message.message),
            duration: const Duration(seconds: 3),
          ),
        );
      }
      Logger.write('JavaScript message received: ${message.message}');
    } catch (error) {
      Logger.write('Error handling JavaScript message: $error', isError: true);
    }
  }
  
  /// Build error widget when WebView fails to load
  Widget _buildErrorWidget() {
    return Obx(() {
      if (!_controller.state.hasError.value) {
        return const SizedBox.shrink();
      }
      
      return Container(
        color: Colors.grey[100],
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.error_outline,
                  size: 64,
                  color: Colors.red,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Failed to load page',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _controller.state.errorMessage.value,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _controller.retryLoading,
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          _getTitle(),
          style: const TextStyle(
            color: Colors.white,
          ),
        ),
        actions: [
          Obx(() {
            if (_controller.state.hasError.value) {
              IconButton(
                icon: const Icon(Icons.refresh, color: Colors.white),
                onPressed: _controller.retryLoading,
                tooltip: 'Retry',
              );
            }
            return const SizedBox.shrink();
          }),
        ],
      ),
      body: Stack(
        children: [
          // Main WebView content
          WebViewWidget(controller: _webViewController),
          
          // Loading indicator
          Obx(() {
            return Visibility(
              visible: _controller.state.isWebLoading.value,
              child: Container(
                color: Colors.black.withValues(alpha: 0.1),
                alignment: Alignment.center,
                child: const MyLoadingWidget(withPadding: true),
              ),
            );
          }),
          
          // Error overlay
          _buildErrorWidget(),
        ],
      ),
    );
  }
  
  @override
  void dispose() {
    // WebView controller cleanup is handled by the controller itself
    super.dispose();
  }
}
