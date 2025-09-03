import 'dart:developer' as developer;

class Logger {
  static const String _defaultTag = "APP";

  static void log(String message, {String tag = _defaultTag}) {
    developer.log(message, name: tag);
  }

  static void debug(String message, {String tag = _defaultTag}) {
    developer.log("DEBUG: $message", name: tag);
  }

  static void info(String message, {String tag = _defaultTag}) {
    developer.log("INFO: $message", name: tag);
  }

  static void warning(String message, {String tag = _defaultTag}) {
    developer.log("WARNING: $message", name: tag, level: 900);
  }

  static void error(String message, {String tag = _defaultTag}) {
    developer.log("ERROR: $message", name: tag, level: 1000);
  }
}
