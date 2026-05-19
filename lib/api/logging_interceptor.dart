import 'package:dio/dio.dart';
import 'package:xframe_mobile/bootstrap.dart';

/// Debug-only request/response logging. Never logs tokens or credentials.
class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    assert(() {
      log.d('HTTP ${options.method} ${options.uri}');
      return true;
    }());
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    assert(() {
      log.d(
        'HTTP ${response.statusCode} ${response.requestOptions.uri}',
      );
      return true;
    }());
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    assert(() {
      log.w(
        'HTTP error ${err.response?.statusCode} ${err.requestOptions.uri}',
      );
      return true;
    }());
    handler.next(err);
  }
}
