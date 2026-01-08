/// Logger utility for development debugging
class AppLogger {
  AppLogger._();

  static bool _enabled = true;

  /// Enable/disable logging
  static void setEnabled(bool enabled) {
    _enabled = enabled;
  }

  /// Log debug message
  static void debug(String message, [String? tag]) {
    if (!_enabled) return;
    _log('DEBUG', tag, message);
  }

  /// Log info message
  static void info(String message, [String? tag]) {
    if (!_enabled) return;
    _log('INFO', tag, message);
  }

  /// Log warning message
  static void warning(String message, [String? tag]) {
    if (!_enabled) return;
    _log('WARNING', tag, message);
  }

  /// Log error message
  static void error(String message, [String? tag, dynamic error]) {
    if (!_enabled) return;
    _log('ERROR', tag, message);
    if (error != null) {
      // ignore: avoid_print
      print('  └── Error: $error');
    }
  }

  static void _log(String level, String? tag, String message) {
    final timestamp = DateTime.now().toIso8601String().substring(11, 23);
    final tagStr = tag != null ? '[$tag]' : '';
    // ignore: avoid_print
    print('[$timestamp][$level]$tagStr $message');
  }
}
