/// Utility class for logging application events and errors
/// Provides consistent logging format across the application
class Logger {
  /// Write a log message with optional error flag
  /// 
  /// [text] The message to log
  /// [isError] Whether this is an error message (default: false)
  static void write(String text, {bool isError = false}) {
    try {
      final timestamp = DateTime.now().toIso8601String();
      final logLevel = isError ? 'ERROR' : 'INFO';
      final formattedMessage = '[$timestamp] $logLevel: $text';
      
      // Use microtask to avoid blocking the main thread
      Future.microtask(() {
        if (isError) {
          // Print error messages to stderr
          print('[31m$formattedMessage[0m'); // Red text for errors
        } else {
          // Print regular messages to stdout
          print(formattedMessage);
        }
      });
    } catch (error) {
      // Fallback logging if the main logging fails
      print('Logger error: $error - Original message: $text');
    }
  }
  
  /// Log an informational message
  /// 
  /// [message] The message to log
  static void info(String message) {
    write(message, isError: false);
  }
  
  /// Log an error message
  /// 
  /// [message] The error message to log
  /// [error] Optional exception object for additional context
  static void error(String message, [Object? error]) {
    final fullMessage = error != null 
        ? '$message: ${error.toString()}' 
        : message;
    write(fullMessage, isError: true);
  }
  
  /// Log a warning message
  /// 
  /// [message] The warning message to log
  static void warning(String message) {
    write('WARNING: $message', isError: false);
  }
  
  /// Log a debug message (only in debug mode)
  /// 
  /// [message] The debug message to log
  static void debug(String message) {
    // Only log debug messages in debug mode
    bool isDebugMode = !const bool.fromEnvironment('dart.vm.product');
    if (isDebugMode) {
      write('DEBUG: $message', isError: false);
    }
  }
}
