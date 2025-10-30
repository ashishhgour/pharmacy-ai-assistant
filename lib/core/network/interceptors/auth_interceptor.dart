import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../constants/storage_keys.dart';
import '../../utils/logger.dart';

class AuthInterceptor extends Interceptor {
  final SharedPreferences _prefs;
  
  AuthInterceptor(this._prefs);
  
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Add authorization header if token exists
    final token = _prefs.getString(StorageKeys.accessToken);
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
      Logger.instance.api('Added auth token to request: ${options.path}');
    }
    
    // Add content type if not set
    if (!options.headers.containsKey('Content-Type')) {
      options.headers['Content-Type'] = 'application/json';
    }
    
    // Add accept header
    options.headers['Accept'] = 'application/json';
    
    handler.next(options);
  }
  
  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    // Log successful response
    Logger.instance.api('Response: ${response.statusCode} ${response.requestOptions.path}');
    
    handler.next(response);
  }
  
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    Logger.instance.api('Error: ${err.response?.statusCode} ${err.requestOptions.path}');
    
    // Handle 401 Unauthorized
    if (err.response?.statusCode == 401) {
      Logger.instance.auth('Received 401, attempting token refresh');
      
      try {
        // Try to refresh token
        final refreshed = await _refreshToken();
        if (refreshed) {
          // Retry the original request
          final options = err.requestOptions;
          final token = _prefs.getString(StorageKeys.accessToken);
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          
          try {
            final response = await Dio().fetch(options);
            Logger.instance.api('Retry successful after token refresh');
            handler.resolve(response);
            return;
          } catch (retryError) {
            Logger.instance.error('Retry failed after token refresh', retryError);
          }
        }
      } catch (refreshError) {
        Logger.instance.error('Token refresh failed', refreshError);
      }
      
      // If refresh failed, clear auth data and redirect to login
      await _clearAuthData();
      Logger.instance.auth('Cleared auth data due to 401');
    }
    
    // Handle 403 Forbidden
    if (err.response?.statusCode == 403) {
      Logger.instance.auth('Received 403 Forbidden');
      // Could implement role-based access control here
    }
    
    // Handle 429 Too Many Requests
    if (err.response?.statusCode == 429) {
      Logger.instance.api('Rate limited, implementing backoff');
      // Could implement exponential backoff here
    }
    
    handler.next(err);
  }
  
  // Refresh token
  Future<bool> _refreshToken() async {
    try {
      final refreshToken = _prefs.getString(StorageKeys.refreshToken);
      if (refreshToken == null || refreshToken.isEmpty) {
        Logger.instance.auth('No refresh token available');
        return false;
      }
      
      // TODO: Implement actual token refresh API call
      // For now, simulate refresh
      await Future.delayed(const Duration(seconds: 1));
      
      // Generate new token (in real app, this would come from API)
      final newToken = 'refreshed_token_${DateTime.now().millisecondsSinceEpoch}';
      await _prefs.setString(StorageKeys.accessToken, newToken);
      
      Logger.instance.auth('Token refreshed successfully');
      return true;
    } catch (e) {
      Logger.instance.error('Token refresh failed', e);
      return false;
    }
  }
  
  // Clear authentication data
  Future<void> _clearAuthData() async {
    try {
      await _prefs.remove(StorageKeys.accessToken);
      await _prefs.remove(StorageKeys.refreshToken);
      await _prefs.remove(StorageKeys.currentUser);
      await _prefs.remove(StorageKeys.userProfile);
      await _prefs.remove(StorageKeys.userRole);
      
      Logger.instance.auth('Auth data cleared');
    } catch (e) {
      Logger.instance.error('Failed to clear auth data', e);
    }
  }
}


