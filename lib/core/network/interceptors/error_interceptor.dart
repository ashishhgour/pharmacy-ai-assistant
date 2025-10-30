import 'package:dio/dio.dart';
import '../../constants/app_constants.dart';
import '../../utils/logger.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    Logger.instance.error('API Error: ${err.type} ${err.message}', err);
    
    // Transform DioException to user-friendly error
    final userFriendlyError = _transformError(err);
    
    // Create new DioException with user-friendly message
    final transformedError = DioException(
      requestOptions: err.requestOptions,
      response: err.response,
      type: err.type,
      error: userFriendlyError,
      stackTrace: err.stackTrace,
    );
    
    handler.next(transformedError);
  }
  
  String _transformError(DioException err) {
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
        return AppConstants.networkErrorMessage;
        
      case DioExceptionType.sendTimeout:
        return 'Request timeout. Please check your connection and try again.';
        
      case DioExceptionType.receiveTimeout:
        return 'Server response timeout. Please try again.';
        
      case DioExceptionType.badResponse:
        return _handleBadResponse(err);
        
      case DioExceptionType.cancel:
        return 'Request was cancelled.';
        
      case DioExceptionType.connectionError:
        return AppConstants.networkErrorMessage;
        
      case DioExceptionType.badCertificate:
        return 'Security certificate error. Please check your connection.';
        
      case DioExceptionType.unknown:
        return _handleUnknownError(err);
    }
  }
  
  String _handleBadResponse(DioException err) {
    final statusCode = err.response?.statusCode;
    
    switch (statusCode) {
      case 400:
        return 'Bad request. Please check your input and try again.';
      case 401:
        return 'Authentication failed. Please log in again.';
      case 403:
        return 'Access denied. You do not have permission to perform this action.';
      case 404:
        return 'The requested resource was not found.';
      case 409:
        return 'Conflict. The resource already exists or is in use.';
      case 422:
        return 'Validation error. Please check your input.';
      case 429:
        return 'Too many requests. Please wait a moment and try again.';
      case 500:
        return AppConstants.serverErrorMessage;
      case 502:
        return 'Bad gateway. The server is temporarily unavailable.';
      case 503:
        return 'Service unavailable. Please try again later.';
      case 504:
        return 'Gateway timeout. Please try again later.';
      default:
        return AppConstants.serverErrorMessage;
    }
  }
  
  String _handleUnknownError(DioException err) {
    // Check if it's a network error
    if (err.message?.contains('SocketException') == true ||
        err.message?.contains('NetworkException') == true) {
      return AppConstants.networkErrorMessage;
    }
    
    // Check if it's a timeout error
    if (err.message?.contains('TimeoutException') == true) {
      return 'Request timeout. Please try again.';
    }
    
    // Check if it's a certificate error
    if (err.message?.contains('CertificateException') == true) {
      return 'Security certificate error. Please check your connection.';
    }
    
    // Default unknown error
    return AppConstants.unknownErrorMessage;
  }
}


