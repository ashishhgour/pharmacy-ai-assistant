enum Flavor {
  development,
  staging,
  production,
}

class FlavorConfig {
  static Flavor _currentFlavor = Flavor.development;
  
  static Flavor get currentFlavor => _currentFlavor;
  
  static void setFlavor(Flavor flavor) {
    _currentFlavor = flavor;
  }
  
  static bool get isDevelopment => _currentFlavor == Flavor.development;
  static bool get isStaging => _currentFlavor == Flavor.staging;
  static bool get isProduction => _currentFlavor == Flavor.production;
  
  // Flavor-specific configurations
  static Map<String, dynamic> get flavorConfig {
    switch (_currentFlavor) {
      case Flavor.development:
        return _developmentConfig;
      case Flavor.staging:
        return _stagingConfig;
      case Flavor.production:
        return _productionConfig;
    }
  }
  
  // Development Flavor Configuration
  static const Map<String, dynamic> _developmentConfig = {
    'appName': 'Pharmacy Assistant Pro (Dev)',
    'appSuffix': '.dev',
    'baseUrl': 'https://dev-api.pharmacyassistant.pro',
    'supabaseUrl': 'https://dev-project.supabase.co',
    'supabaseAnonKey': 'dev-anon-key',
    'openaiApiKey': 'dev-openai-key',
    'enableDebugLogging': true,
    'enableAnalytics': false,
    'enableCrashReporting': false,
    'enableBiometricAuth': false,
    'enableOfflineMode': true,
    'apiTimeout': 30000,
    'cacheExpiration': 5,
    'maxRetryAttempts': 3,
    'logLevel': 'debug',
    'enableMockData': true,
    'enableTestMode': true,
    'enableHotReload': true,
    'enablePerformanceOverlay': true,
    'enableDebugBanner': true,
    'enableErrorBoundary': false,
    'enableSentry': false,
    'enableFirebase': false,
  };
  
  // Staging Flavor Configuration
  static const Map<String, dynamic> _stagingConfig = {
    'appName': 'Pharmacy Assistant Pro (Staging)',
    'appSuffix': '.staging',
    'baseUrl': 'https://staging-api.pharmacyassistant.pro',
    'supabaseUrl': 'https://staging-project.supabase.co',
    'supabaseAnonKey': 'staging-anon-key',
    'openaiApiKey': 'staging-openai-key',
    'enableDebugLogging': true,
    'enableAnalytics': true,
    'enableCrashReporting': true,
    'enableBiometricAuth': true,
    'enableOfflineMode': true,
    'apiTimeout': 20000,
    'cacheExpiration': 15,
    'maxRetryAttempts': 2,
    'logLevel': 'info',
    'enableMockData': false,
    'enableTestMode': true,
    'enableHotReload': false,
    'enablePerformanceOverlay': false,
    'enableDebugBanner': false,
    'enableErrorBoundary': true,
    'enableSentry': true,
    'enableFirebase': true,
  };
  
  // Production Flavor Configuration
  static const Map<String, dynamic> _productionConfig = {
    'appName': 'Pharmacy Assistant Pro',
    'appSuffix': '',
    'baseUrl': 'https://api.pharmacyassistant.pro',
    'supabaseUrl': 'https://prod-project.supabase.co',
    'supabaseAnonKey': 'prod-anon-key',
    'openaiApiKey': 'prod-openai-key',
    'enableDebugLogging': false,
    'enableAnalytics': true,
    'enableCrashReporting': true,
    'enableBiometricAuth': true,
    'enableOfflineMode': true,
    'apiTimeout': 15000,
    'cacheExpiration': 30,
    'maxRetryAttempts': 1,
    'logLevel': 'error',
    'enableMockData': false,
    'enableTestMode': false,
    'enableHotReload': false,
    'enablePerformanceOverlay': false,
    'enableDebugBanner': false,
    'enableErrorBoundary': true,
    'enableSentry': true,
    'enableFirebase': true,
  };
  
  // Getters for common configuration values
  static String get appName => flavorConfig['appName'] as String;
  static String get appSuffix => flavorConfig['appSuffix'] as String;
  static String get baseUrl => flavorConfig['baseUrl'] as String;
  static String get supabaseUrl => flavorConfig['supabaseUrl'] as String;
  static String get supabaseAnonKey => flavorConfig['supabaseAnonKey'] as String;
  static String get openaiApiKey => flavorConfig['openaiApiKey'] as String;
  static bool get enableDebugLogging => flavorConfig['enableDebugLogging'] as bool;
  static bool get enableAnalytics => flavorConfig['enableAnalytics'] as bool;
  static bool get enableCrashReporting => flavorConfig['enableCrashReporting'] as bool;
  static bool get enableBiometricAuth => flavorConfig['enableBiometricAuth'] as bool;
  static bool get enableOfflineMode => flavorConfig['enableOfflineMode'] as bool;
  static int get apiTimeout => flavorConfig['apiTimeout'] as int;
  static int get cacheExpiration => flavorConfig['cacheExpiration'] as int;
  static int get maxRetryAttempts => flavorConfig['maxRetryAttempts'] as int;
  static String get logLevel => flavorConfig['logLevel'] as String;
  static bool get enableMockData => flavorConfig['enableMockData'] as bool;
  static bool get enableTestMode => flavorConfig['enableTestMode'] as bool;
  static bool get enableHotReload => flavorConfig['enableHotReload'] as bool;
  static bool get enablePerformanceOverlay => flavorConfig['enablePerformanceOverlay'] as bool;
  static bool get enableDebugBanner => flavorConfig['enableDebugBanner'] as bool;
  static bool get enableErrorBoundary => flavorConfig['enableErrorBoundary'] as bool;
  static bool get enableSentry => flavorConfig['enableSentry'] as bool;
  static bool get enableFirebase => flavorConfig['enableFirebase'] as bool;
  
  // Get a specific configuration value
  static T getValue<T>(String key, {T? defaultValue}) {
    final value = flavorConfig[key];
    if (value is T) {
      return value;
    }
    return defaultValue ?? (T == bool ? false as T : null as T);
  }
  
  // Get all configuration keys
  static List<String> get allKeys => flavorConfig.keys.toList();
  
  // Check if a key exists
  static bool hasKey(String key) => flavorConfig.containsKey(key);
  
  // Get configuration summary
  static Map<String, dynamic> getConfigSummary() {
    return {
      'flavor': _currentFlavor.name,
      'appName': appName,
      'appSuffix': appSuffix,
      'baseUrl': baseUrl,
      'supabaseUrl': supabaseUrl,
      'supabaseAnonKey': supabaseAnonKey.isNotEmpty ? '***' : 'Not set',
      'openaiApiKey': openaiApiKey.isNotEmpty ? '***' : 'Not set',
      'enableDebugLogging': enableDebugLogging,
      'enableAnalytics': enableAnalytics,
      'enableCrashReporting': enableCrashReporting,
      'enableBiometricAuth': enableBiometricAuth,
      'enableOfflineMode': enableOfflineMode,
      'apiTimeout': apiTimeout,
      'cacheExpiration': cacheExpiration,
      'maxRetryAttempts': maxRetryAttempts,
      'logLevel': logLevel,
      'enableMockData': enableMockData,
      'enableTestMode': enableTestMode,
      'enableHotReload': enableHotReload,
      'enablePerformanceOverlay': enablePerformanceOverlay,
      'enableDebugBanner': enableDebugBanner,
      'enableErrorBoundary': enableErrorBoundary,
      'enableSentry': enableSentry,
      'enableFirebase': enableFirebase,
    };
  }
}


