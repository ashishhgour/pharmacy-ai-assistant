import 'package:logger/logger.dart' as logger;
import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';
import '../config/app_config.dart';

class Logger {
  static Logger? _instance;
  static Logger get instance => _instance ??= Logger._();

  Logger._();

  late final logger.Logger _logger;

  void initialize() {
    _logger = logger.Logger(
      printer: logger.PrettyPrinter(
        methodCount: 2,
        errorMethodCount: 8,
        lineLength: 120,
        colors: true,
        printEmojis: true,
        dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
      ),
      level: _getLogLevel(),
    );
  }

  logger.Level _getLogLevel() {
    if (!AppConfig.instance.enableDebugLogging) {
      return logger.Level.off;
    }

    switch (AppConfig.instance.environment) {
      case 'development':
        return logger.Level.debug;
      case 'staging':
        return logger.Level.info;
      case 'production':
        return logger.Level.error;
      default:
        return logger.Level.debug;
    }
  }

  void debug(String message, [dynamic error, StackTrace? stackTrace]) {
    if (kDebugMode && AppConfig.instance.enableDebugLogging) {
      _logger.d(message, error: error, stackTrace: stackTrace);
    }
  }

  void info(String message, [dynamic error, StackTrace? stackTrace]) {
    if (kDebugMode && AppConfig.instance.enableDebugLogging) {
      _logger.i(message, error: error, stackTrace: stackTrace);
    }
  }

  void warning(String message, [dynamic error, StackTrace? stackTrace]) {
    if (kDebugMode && AppConfig.instance.enableDebugLogging) {
      _logger.w(message, error: error, stackTrace: stackTrace);
    }
  }

  void error(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.e(message, error: error, stackTrace: stackTrace);
  }

  void fatal(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.f(message, error: error, stackTrace: stackTrace);
  }

  void trace(String message, [dynamic error, StackTrace? stackTrace]) {
    if (kDebugMode && AppConfig.instance.enableDebugLogging) {
      _logger.t(message, error: error, stackTrace: stackTrace);
    }
  }

  // Specific logging methods for different modules
  void auth(String message, [dynamic error, StackTrace? stackTrace]) {
    debug('[AUTH] $message', error, stackTrace);
  }

  void api(String message, [dynamic error, StackTrace? stackTrace]) {
    debug('[API] $message', error, stackTrace);
  }

  void database(String message, [dynamic error, StackTrace? stackTrace]) {
    debug('[DATABASE] $message', error, stackTrace);
  }

  void chat(String message, [dynamic error, StackTrace? stackTrace]) {
    debug('[CHAT] $message', error, stackTrace);
  }

  void exam(String message, [dynamic error, StackTrace? stackTrace]) {
    debug('[EXAM] $message', error, stackTrace);
  }

  void drug(String message, [dynamic error, StackTrace? stackTrace]) {
    debug('[DRUG] $message', error, stackTrace);
  }

  void ui(String message, [dynamic error, StackTrace? stackTrace]) {
    debug('[UI] $message', error, stackTrace);
  }

  void network(String message, [dynamic error, StackTrace? stackTrace]) {
    debug('[NETWORK] $message', error, stackTrace);
  }

  void storage(String message, [dynamic error, StackTrace? stackTrace]) {
    debug('[STORAGE] $message', error, stackTrace);
  }

  void analytics(String message, [dynamic error, StackTrace? stackTrace]) {
    debug('[ANALYTICS] $message', error, stackTrace);
  }

  void performance(String message, [dynamic error, StackTrace? stackTrace]) {
    debug('[PERFORMANCE] $message', error, stackTrace);
  }

  void security(String message, [dynamic error, StackTrace? stackTrace]) {
    debug('[SECURITY] $message', error, stackTrace);
  }

  void crash(String message, [dynamic error, StackTrace? stackTrace]) {
    error('[CRASH] $message', error, stackTrace);
  }

  void exception(String message, [dynamic error, StackTrace? stackTrace]) {
    error('[EXCEPTION] $message', error, stackTrace);
  }

  // Performance logging
  void startTimer(String name) {
    if (kDebugMode && AppConfig.instance.enableDebugLogging) {
      _logger.d('[TIMER] Started: $name');
    }
  }

  void endTimer(String name, Duration duration) {
    if (kDebugMode && AppConfig.instance.enableDebugLogging) {
      _logger.d('[TIMER] Ended: $name - ${duration.inMilliseconds}ms');
    }
  }

  // Memory logging
  void memoryUsage(String context) {
    if (kDebugMode && AppConfig.instance.enableDebugLogging) {
      _logger.d('[MEMORY] $context');
    }
  }

  // Network logging
  void networkRequest(
    String method,
    String url,
    Map<String, dynamic>? headers,
    dynamic body,
  ) {
    if (kDebugMode && AppConfig.instance.enableDebugLogging) {
      _logger.d('[NETWORK] $method $url');
      if (headers != null) {
        _logger.d('[NETWORK] Headers: $headers');
      }
      if (body != null) {
        _logger.d('[NETWORK] Body: $body');
      }
    }
  }

  void networkResponse(String url, int statusCode, dynamic response) {
    if (kDebugMode && AppConfig.instance.enableDebugLogging) {
      _logger.d('[NETWORK] Response: $statusCode $url');
      _logger.d('[NETWORK] Response Body: $response');
    }
  }

  void networkError(String url, dynamic error) {
    _logger.e('[NETWORK] Error: $url', error: error);
  }

  // User action logging
  void userAction(String action, Map<String, dynamic>? parameters) {
    if (kDebugMode && AppConfig.instance.enableDebugLogging) {
      _logger.d('[USER] Action: $action');
      if (parameters != null) {
        _logger.d('[USER] Parameters: $parameters');
      }
    }
  }

  // Feature usage logging
  void featureUsage(String feature, Map<String, dynamic>? metadata) {
    if (kDebugMode && AppConfig.instance.enableDebugLogging) {
      _logger.d('[FEATURE] Used: $feature');
      if (metadata != null) {
        _logger.d('[FEATURE] Metadata: $metadata');
      }
    }
  }

  // Error reporting
  void reportError(
    String message,
    dynamic error,
    StackTrace? stackTrace, {
    Map<String, dynamic>? context,
  }) {
    this.error(message, error, stackTrace);

    if (context != null) {
      _logger.d('[ERROR_CONTEXT] $context');
    }

    // Here you would typically send to crash reporting service
    // e.g., Sentry, Firebase Crashlytics, etc.
  }

  // Log rotation (if needed)
  void rotateLogs() {
    if (kDebugMode && AppConfig.instance.enableDebugLogging) {
      _logger.d('[LOGGER] Rotating logs');
    }
  }

  // Clear logs
  void clearLogs() {
    if (kDebugMode && AppConfig.instance.enableDebugLogging) {
      _logger.d('[LOGGER] Clearing logs');
    }
  }
}
