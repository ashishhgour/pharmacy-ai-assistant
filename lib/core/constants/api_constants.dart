class ApiConstants {
  // Base URLs
  static const String baseUrl = 'https://api.pharmacyassistant.pro';
  static const String supabaseUrl = 'https://your-project.supabase.co';
  static const String openaiUrl = 'https://api.openai.com/v1';
  
  // API Endpoints
  static const String authEndpoint = '/auth';
  static const String chatEndpoint = '/chat';
  static const String examEndpoint = '/exam';
  static const String drugEndpoint = '/drug';
  static const String userEndpoint = '/user';
  static const String settingsEndpoint = '/settings';
  
  // Authentication Endpoints
  static const String loginEndpoint = '$authEndpoint/login';
  static const String registerEndpoint = '$authEndpoint/register';
  static const String logoutEndpoint = '$authEndpoint/logout';
  static const String refreshTokenEndpoint = '$authEndpoint/refresh';
  static const String forgotPasswordEndpoint = '$authEndpoint/forgot-password';
  static const String resetPasswordEndpoint = '$authEndpoint/reset-password';
  
  // Chat Endpoints
  static const String sendMessageEndpoint = '$chatEndpoint/send';
  static const String getChatHistoryEndpoint = '$chatEndpoint/history';
  static const String deleteChatEndpoint = '$chatEndpoint/delete';
  static const String exportChatEndpoint = '$chatEndpoint/export';
  
  // Exam Endpoints
  static const String generateExamEndpoint = '$examEndpoint/generate';
  static const String submitExamEndpoint = '$examEndpoint/submit';
  static const String getExamResultsEndpoint = '$examEndpoint/results';
  static const String getExamHistoryEndpoint = '$examEndpoint/history';
  
  // Drug Information Endpoints
  static const String searchDrugEndpoint = '$drugEndpoint/search';
  static const String getDrugInfoEndpoint = '$drugEndpoint/info';
  static const String getDrugInteractionsEndpoint = '$drugEndpoint/interactions';
  static const String getDrugSubstitutesEndpoint = '$drugEndpoint/substitutes';
  
  // User Endpoints
  static const String getUserProfileEndpoint = '$userEndpoint/profile';
  static const String updateUserProfileEndpoint = '$userEndpoint/profile';
  static const String getUserStatsEndpoint = '$userEndpoint/stats';
  
  // Settings Endpoints
  static const String getUserSettingsEndpoint = '$settingsEndpoint/user';
  static const String updateUserSettingsEndpoint = '$settingsEndpoint/user';
  static const String getAppSettingsEndpoint = '$settingsEndpoint/app';
  
  // OpenAI Endpoints
  static const String openaiChatEndpoint = '$openaiUrl/chat/completions';
  static const String openaiModelsEndpoint = '$openaiUrl/models';
  
  // Supabase Endpoints
  static const String supabaseAuthEndpoint = '$supabaseUrl/auth/v1';
  static const String supabaseRestEndpoint = '$supabaseUrl/rest/v1';
  static const String supabaseRealtimeEndpoint = '$supabaseUrl/realtime/v1';
  
  // Headers
  static const String contentTypeHeader = 'Content-Type';
  static const String authorizationHeader = 'Authorization';
  static const String acceptHeader = 'Accept';
  static const String userAgentHeader = 'User-Agent';
  
  // Content Types
  static const String jsonContentType = 'application/json';
  static const String formUrlEncodedContentType = 'application/x-www-form-urlencoded';
  static const String multipartContentType = 'multipart/form-data';
  
  // API Versions
  static const String apiVersion = 'v1';
  static const String openaiApiVersion = '2024-02-15';
  
  // Rate Limiting
  static const int maxRequestsPerMinute = 60;
  static const int maxRequestsPerHour = 1000;
  static const int maxRequestsPerDay = 10000;
  
  // Request Timeouts
  static const int connectTimeout = 30000; // 30 seconds
  static const int receiveTimeout = 60000; // 60 seconds
  static const int sendTimeout = 30000; // 30 seconds
  
  // Retry Configuration
  static const int maxRetryAttempts = 3;
  static const int retryDelayMs = 1000;
  static const double retryBackoffMultiplier = 2.0;
  
  // File Upload
  static const int maxFileSize = 10 * 1024 * 1024; // 10MB
  static const List<String> allowedImageTypes = ['jpg', 'jpeg', 'png', 'gif', 'webp'];
  static const List<String> allowedDocumentTypes = ['pdf', 'doc', 'docx', 'txt'];
  
  // Pagination
  static const String pageParam = 'page';
  static const String limitParam = 'limit';
  static const String offsetParam = 'offset';
  static const String sortParam = 'sort';
  static const String orderParam = 'order';
  
  // Search Parameters
  static const String queryParam = 'q';
  static const String categoryParam = 'category';
  static const String typeParam = 'type';
  static const String statusParam = 'status';
  static const String dateFromParam = 'date_from';
  static const String dateToParam = 'date_to';
}


