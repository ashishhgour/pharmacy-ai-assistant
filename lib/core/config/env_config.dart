enum Environment {
  development,
  staging,
  production,
}

class EnvConfig {
  static Environment _currentEnvironment = Environment.development;
  
  static Environment get currentEnvironment => _currentEnvironment;
  
  static void setEnvironment(Environment environment) {
    _currentEnvironment = environment;
  }
  
  static bool get isDevelopment => _currentEnvironment == Environment.development;
  static bool get isStaging => _currentEnvironment == Environment.staging;
  static bool get isProduction => _currentEnvironment == Environment.production;
  
  // Development Configuration
  static const Map<String, dynamic> developmentConfig = {
    'debugMode': true,
    'logLevel': 'debug',
    'apiTimeout': 30000,
    'cacheExpiration': 5,
    'maxRetryAttempts': 3,
    'enableMockData': true,
    'enableTestMode': true,
    'enableHotReload': true,
    'enablePerformanceOverlay': true,
    'enableDebugBanner': true,
  };
  
  // Staging Configuration
  static const Map<String, dynamic> stagingConfig = {
    'debugMode': false,
    'logLevel': 'info',
    'apiTimeout': 20000,
    'cacheExpiration': 15,
    'maxRetryAttempts': 2,
    'enableMockData': false,
    'enableTestMode': false,
    'enableHotReload': false,
    'enablePerformanceOverlay': false,
    'enableDebugBanner': false,
  };
  
  // Production Configuration
  static const Map<String, dynamic> productionConfig = {
    'debugMode': false,
    'logLevel': 'error',
    'apiTimeout': 15000,
    'cacheExpiration': 30,
    'maxRetryAttempts': 1,
    'enableMockData': false,
    'enableTestMode': false,
    'enableHotReload': false,
    'enablePerformanceOverlay': false,
    'enableDebugBanner': false,
  };
  
  static Map<String, dynamic> get currentConfig {
    switch (_currentEnvironment) {
      case Environment.development:
        return developmentConfig;
      case Environment.staging:
        return stagingConfig;
      case Environment.production:
        return productionConfig;
    }
  }
  
  static T getValue<T>(String key, {T? defaultValue}) {
    final value = currentConfig[key];
    if (value is T) {
      return value;
    }
    return defaultValue ?? (T == bool ? false as T : null as T);
  }
  
  static bool get debugMode => getValue<bool>('debugMode', defaultValue: false);
  static String get logLevel => getValue<String>('logLevel', defaultValue: 'info');
  static int get apiTimeout => getValue<int>('apiTimeout', defaultValue: 30000);
  static int get cacheExpiration => getValue<int>('cacheExpiration', defaultValue: 30);
  static int get maxRetryAttempts => getValue<int>('maxRetryAttempts', defaultValue: 3);
  static bool get enableMockData => getValue<bool>('enableMockData', defaultValue: false);
  static bool get enableTestMode => getValue<bool>('enableTestMode', defaultValue: false);
  static bool get enableHotReload => getValue<bool>('enableHotReload', defaultValue: false);
  static bool get enablePerformanceOverlay => getValue<bool>('enablePerformanceOverlay', defaultValue: false);
  static bool get enableDebugBanner => getValue<bool>('enableDebugBanner', defaultValue: false);
}


