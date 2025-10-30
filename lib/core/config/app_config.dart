import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:package_info_plus/package_info_plus.dart';

class AppConfig {
  static AppConfig? _instance;
  static AppConfig get instance => _instance ??= AppConfig._();

  AppConfig._();

  // App Information
  String? _appName;
  String? _appVersion;
  String? _buildNumber;
  String? _packageName;

  // API Configuration
  String? _baseUrl;
  String? _supabaseUrl;
  String? _supabaseAnonKey;
  String? _openaiApiKey;

  // Feature Flags
  bool _enableBiometricAuth = true;
  bool _enableOfflineMode = true;
  bool _enableAnalytics = true;
  bool _enableCrashReporting = true;
  bool _enableDebugLogging = false;
  bool _useMockMode = false;

  // Environment
  String _environment = 'development';

  // Getters
  String get appName => _appName ?? 'Pharmacy Assistant Pro';
  String get appVersion => _appVersion ?? '1.0.0';
  String get buildNumber => _buildNumber ?? '1';
  String get packageName => _packageName ?? 'com.pharmacyassistant.pro';

  String get baseUrl => _baseUrl ?? 'https://api.pharmacyassistant.pro';
  String get supabaseUrl => _supabaseUrl ?? '';
  String get supabaseAnonKey => _supabaseAnonKey ?? '';
  String get openaiApiKey => _openaiApiKey ?? '';

  bool get enableBiometricAuth => _enableBiometricAuth;
  bool get enableOfflineMode => _enableOfflineMode;
  bool get enableAnalytics => _enableAnalytics;
  bool get enableCrashReporting => _enableCrashReporting;
  bool get enableDebugLogging => _enableDebugLogging;
  bool get useMockMode => _useMockMode;

  String get environment => _environment;
  bool get isDevelopment => _environment == 'development';
  bool get isStaging => _environment == 'staging';
  bool get isProduction => _environment == 'production';

  // Initialize configuration
  Future<void> initialize() async {
    try {
      // Load environment variables
      try {
        await dotenv.load(fileName: '.env');
      } catch (e) {
        // Try loading from root if not found
        await dotenv.load(fileName: 'assets/.env', isOptional: true);
      }

      // Load package info
      final packageInfo = await PackageInfo.fromPlatform();
      _appName = packageInfo.appName;
      _appVersion = packageInfo.version;
      _buildNumber = packageInfo.buildNumber;
      _packageName = packageInfo.packageName;

      // Load environment configuration
      _environment = dotenv.env['ENVIRONMENT'] ?? 'development';

      // Load API configuration
      _baseUrl = dotenv.env['BASE_URL'];
      _supabaseUrl = dotenv.env['SUPABASE_URL'];
      _supabaseAnonKey = dotenv.env['SUPABASE_ANON_KEY'];
      _openaiApiKey = dotenv.env['OPENAI_API_KEY'];

      // Load feature flags
      _enableBiometricAuth =
          dotenv.env['ENABLE_BIOMETRIC_AUTH']?.toLowerCase() == 'true';
      _enableOfflineMode =
          dotenv.env['ENABLE_OFFLINE_MODE']?.toLowerCase() == 'true';
      _enableAnalytics =
          dotenv.env['ENABLE_ANALYTICS']?.toLowerCase() == 'true';
      _enableCrashReporting =
          dotenv.env['ENABLE_CRASH_REPORTING']?.toLowerCase() == 'true';
      _enableDebugLogging =
          dotenv.env['ENABLE_DEBUG_LOGGING']?.toLowerCase() == 'true';
      _useMockMode = dotenv.env['USE_MOCK_MODE']?.toLowerCase() == 'true';
    } catch (e) {
      // Fallback to default values if .env file is not found
      _environment = 'development';
      _enableDebugLogging = true;
      _useMockMode = false;
    }
  }

  // Update configuration at runtime
  void updateConfig({
    String? environment,
    String? baseUrl,
    String? supabaseUrl,
    String? supabaseAnonKey,
    String? openaiApiKey,
    bool? enableBiometricAuth,
    bool? enableOfflineMode,
    bool? enableAnalytics,
    bool? enableCrashReporting,
    bool? enableDebugLogging,
    bool? useMockMode,
  }) {
    if (environment != null) _environment = environment;
    if (baseUrl != null) _baseUrl = baseUrl;
    if (supabaseUrl != null) _supabaseUrl = supabaseUrl;
    if (supabaseAnonKey != null) _supabaseAnonKey = supabaseAnonKey;
    if (openaiApiKey != null) _openaiApiKey = openaiApiKey;
    if (enableBiometricAuth != null) _enableBiometricAuth = enableBiometricAuth;
    if (enableOfflineMode != null) _enableOfflineMode = enableOfflineMode;
    if (enableAnalytics != null) _enableAnalytics = enableAnalytics;
    if (enableCrashReporting != null) {
      _enableCrashReporting = enableCrashReporting;
    }
    if (enableDebugLogging != null) _enableDebugLogging = enableDebugLogging;
    if (useMockMode != null) _useMockMode = useMockMode;
  }

  // Get environment-specific configuration
  Map<String, dynamic> getEnvironmentConfig() {
    switch (_environment) {
      case 'development':
        return {
          'debugMode': true,
          'logLevel': 'debug',
          'apiTimeout': 30000,
          'cacheExpiration': 5, // 5 minutes
          'maxRetryAttempts': 3,
        };
      case 'staging':
        return {
          'debugMode': false,
          'logLevel': 'info',
          'apiTimeout': 20000,
          'cacheExpiration': 15, // 15 minutes
          'maxRetryAttempts': 2,
        };
      case 'production':
        return {
          'debugMode': false,
          'logLevel': 'error',
          'apiTimeout': 15000,
          'cacheExpiration': 30, // 30 minutes
          'maxRetryAttempts': 1,
        };
      default:
        return {
          'debugMode': true,
          'logLevel': 'debug',
          'apiTimeout': 30000,
          'cacheExpiration': 5,
          'maxRetryAttempts': 3,
        };
    }
  }

  // Validate configuration
  bool validateConfig() {
    if (isProduction) {
      return _supabaseUrl?.isNotEmpty == true &&
          _supabaseAnonKey?.isNotEmpty == true &&
          _openaiApiKey?.isNotEmpty == true;
    }
    return true; // Development and staging can have missing keys
  }

  // Get configuration summary
  Map<String, dynamic> getConfigSummary() {
    return {
      'appName': appName,
      'appVersion': appVersion,
      'buildNumber': buildNumber,
      'packageName': packageName,
      'environment': environment,
      'baseUrl': baseUrl,
      'supabaseUrl': _supabaseUrl?.isNotEmpty == true ? '***' : 'Not set',
      'supabaseAnonKey': _supabaseAnonKey?.isNotEmpty == true
          ? '***'
          : 'Not set',
      'openaiApiKey': _openaiApiKey?.isNotEmpty == true ? '***' : 'Not set',
      'enableBiometricAuth': enableBiometricAuth,
      'enableOfflineMode': enableOfflineMode,
      'enableAnalytics': enableAnalytics,
      'enableCrashReporting': enableCrashReporting,
      'enableDebugLogging': enableDebugLogging,
      'useMockMode': useMockMode,
    };
  }
}
