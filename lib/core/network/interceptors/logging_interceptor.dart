import 'package:dio/dio.dart';
import '../../config/app_config.dart';
import '../../utils/logger.dart';

class LoggingInterceptor extends Interceptor {
  LoggingInterceptor();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (AppConfig.instance.enableDebugLogging) {
      Logger.instance.api('Request: ${options.method} ${options.uri}');

      if (options.headers.isNotEmpty) {
        Logger.instance.api('Headers: ${options.headers}');
      }

      if (options.data != null) {
        Logger.instance.api('Body: ${options.data}');
      }

      if (options.queryParameters.isNotEmpty) {
        Logger.instance.api('Query Parameters: ${options.queryParameters}');
      }
    }

    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (AppConfig.instance.enableDebugLogging) {
      Logger.instance.api(
        'Response: ${response.statusCode} ${response.requestOptions.uri}',
      );

      if (response.headers.map.isNotEmpty) {
        Logger.instance.api('Response Headers: ${response.headers.map}');
      }

      if (response.data != null) {
        Logger.instance.api('Response Body: ${response.data}');
      }
    }

    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (AppConfig.instance.enableDebugLogging) {
      Logger.instance.api('Error: ${err.type} ${err.message}');

      if (err.response != null) {
        Logger.instance.api(
          'Error Response: ${err.response?.statusCode} ${err.response?.requestOptions.uri}',
        );
        Logger.instance.api('Error Data: ${err.response?.data}');
      }

      if (err.requestOptions.data != null) {
        Logger.instance.api('Request Data: ${err.requestOptions.data}');
      }

      Logger.instance.api('Stack Trace: ${err.stackTrace}');
    }

    handler.next(err);
  }
}

