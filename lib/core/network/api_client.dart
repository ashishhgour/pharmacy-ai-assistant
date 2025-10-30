import 'package:dio/dio.dart';
import '../utils/logger.dart';

class ApiClient {
  final Dio _dio;
  
  ApiClient(this._dio);
  
  // GET request
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      Logger.instance.api('GET $path');
      final response = await _dio.get<T>(
        path,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      Logger.instance.api('GET $path - Status: ${response.statusCode}');
      return response;
    } catch (e) {
      Logger.instance.api('GET $path - Error: $e');
      rethrow;
    }
  }
  
  // POST request
  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      Logger.instance.api('POST $path');
      final response = await _dio.post<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      Logger.instance.api('POST $path - Status: ${response.statusCode}');
      return response;
    } catch (e) {
      Logger.instance.api('POST $path - Error: $e');
      rethrow;
    }
  }
  
  // PUT request
  Future<Response<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      Logger.instance.api('PUT $path');
      final response = await _dio.put<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      Logger.instance.api('PUT $path - Status: ${response.statusCode}');
      return response;
    } catch (e) {
      Logger.instance.api('PUT $path - Error: $e');
      rethrow;
    }
  }
  
  // DELETE request
  Future<Response<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      Logger.instance.api('DELETE $path');
      final response = await _dio.delete<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      Logger.instance.api('DELETE $path - Status: ${response.statusCode}');
      return response;
    } catch (e) {
      Logger.instance.api('DELETE $path - Error: $e');
      rethrow;
    }
  }
  
  // PATCH request
  Future<Response<T>> patch<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      Logger.instance.api('PATCH $path');
      final response = await _dio.patch<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      Logger.instance.api('PATCH $path - Status: ${response.statusCode}');
      return response;
    } catch (e) {
      Logger.instance.api('PATCH $path - Error: $e');
      rethrow;
    }
  }
  
  // Upload file
  Future<Response<T>> uploadFile<T>(
    String path,
    String filePath, {
    String? fileName,
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
  }) async {
    try {
      Logger.instance.api('UPLOAD $path');
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(
          filePath,
          filename: fileName,
        ),
        if (data != null) ...data,
      });
      
      final response = await _dio.post<T>(
        path,
        data: formData,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
      );
      Logger.instance.api('UPLOAD $path - Status: ${response.statusCode}');
      return response;
    } catch (e) {
      Logger.instance.api('UPLOAD $path - Error: $e');
      rethrow;
    }
  }
  
  // Download file
  Future<Response> downloadFile(
    String path,
    String savePath, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      Logger.instance.api('DOWNLOAD $path');
      final response = await _dio.download(
        path,
        savePath,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );
      Logger.instance.api('DOWNLOAD $path - Status: ${response.statusCode}');
      return response;
    } catch (e) {
      Logger.instance.api('DOWNLOAD $path - Error: $e');
      rethrow;
    }
  }
  
  // Set base URL
  void setBaseUrl(String baseUrl) {
    _dio.options.baseUrl = baseUrl;
  }
  
  // Set timeout
  void setTimeout(Duration timeout) {
    _dio.options.connectTimeout = timeout;
    _dio.options.receiveTimeout = timeout;
    _dio.options.sendTimeout = timeout;
  }
  
  // Add interceptor
  void addInterceptor(Interceptor interceptor) {
    _dio.interceptors.add(interceptor);
  }
  
  // Remove interceptor
  void removeInterceptor(Interceptor interceptor) {
    _dio.interceptors.remove(interceptor);
  }
  
  // Clear interceptors
  void clearInterceptors() {
    _dio.interceptors.clear();
  }
  
  // Get Dio instance
  Dio get dio => _dio;
}
