class AppConstants {
  // App Information
  static const String appName = 'Pharmacy Assistant Pro';
  static const String appVersion = '1.0.0';
  static const String appBuildNumber = '1';
  
  // API Configuration
  static const int apiTimeout = 30000; // 30 seconds
  static const int maxRetryAttempts = 3;
  static const int retryDelay = 1000; // 1 second
  
  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
  
  // Cache Configuration
  static const int cacheExpirationMinutes = 30;
  static const int maxCacheSize = 50 * 1024 * 1024; // 50MB
  
  // UI Configuration
  static const double defaultPadding = 16.0;
  static const double defaultMargin = 8.0;
  static const double defaultBorderRadius = 8.0;
  static const double defaultElevation = 2.0;
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
  
  // Validation
  static const int minPasswordLength = 8;
  static const int maxMessageLength = 2000;
  static const int maxChatHistoryDays = 30;
  
  // Pharmacy Specific
  static const int maxExamQuestions = 50;
  static const int examTimeLimitMinutes = 60;
  static const int maxDrugSearchResults = 20;
  
  // Error Messages
  static const String networkErrorMessage = 'Network connection error. Please check your internet connection.';
  static const String serverErrorMessage = 'Server error. Please try again later.';
  static const String unknownErrorMessage = 'An unexpected error occurred. Please try again.';
  static const String validationErrorMessage = 'Please check your input and try again.';
  
  // Success Messages
  static const String loginSuccessMessage = 'Login successful';
  static const String logoutSuccessMessage = 'Logout successful';
  static const String messageSentSuccessMessage = 'Message sent successfully';
  static const String examSubmittedSuccessMessage = 'Exam submitted successfully';
  
  // Storage Keys
  static const String userTokenKey = 'user_token';
  static const String userDataKey = 'user_data';
  static const String themeKey = 'theme_mode';
  static const String languageKey = 'language';
  static const String notificationsKey = 'notifications_enabled';
  static const String biometricKey = 'biometric_enabled';
  
  // Feature Flags
  static const bool enableBiometricAuth = true;
  static const bool enableOfflineMode = true;
  static const bool enableAnalytics = true;
  static const bool enableCrashReporting = true;
  static const bool enableDebugLogging = true;
}


