import 'dart:async';

import 'package:dio/dio.dart';
import 'package:xframe_mobile/auth/auth_repository.dart';
import 'package:xframe_mobile/auth/re_login_notifier.dart';
import 'package:xframe_mobile/auth/token_session.dart';
import 'package:xframe_mobile/bootstrap.dart';

/// Attaches the access token and performs a single serialized refresh on 401.
class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor({
    required this.session,
    required this.authRepository,
    required this.reLoginNotifier,
    required Dio dio,
  }) : _dio = dio;

  final TokenSession session;
  final AuthRepository authRepository;
  final ReLoginNotifier reLoginNotifier;
  final Dio _dio;

  Future<void>? _refreshInFlight;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = session.accessToken;
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode != 401) {
      handler.next(err);
      return;
    }

    final path = err.requestOptions.path;
    if (path.contains('/api/auth/login') ||
        path.contains('/api/auth/refresh')) {
      handler.next(err);
      return;
    }

    try {
      await _refreshOnce();
      final response = await _retry(err.requestOptions);
      handler.resolve(response);
    } on Exception catch (e, st) {
      log.w('AuthInterceptor: refresh failed', error: e, stackTrace: st);
      reLoginNotifier.notify();
      handler.next(err);
    }
  }

  Future<void> _refreshOnce() {
    _refreshInFlight ??= authRepository.refreshTokens().whenComplete(() {
      _refreshInFlight = null;
    });
    return _refreshInFlight!;
  }

  Future<Response<dynamic>> _retry(RequestOptions requestOptions) {
    final options = Options(
      method: requestOptions.method,
      headers: requestOptions.headers,
      responseType: requestOptions.responseType,
      contentType: requestOptions.contentType,
      extra: requestOptions.extra,
      followRedirects: requestOptions.followRedirects,
      validateStatus: requestOptions.validateStatus,
      receiveTimeout: requestOptions.receiveTimeout,
      sendTimeout: requestOptions.sendTimeout,
    );

    return _dio.request<dynamic>(
      requestOptions.path,
      data: requestOptions.data,
      queryParameters: requestOptions.queryParameters,
      options: options,
      cancelToken: requestOptions.cancelToken,
      onReceiveProgress: requestOptions.onReceiveProgress,
      onSendProgress: requestOptions.onSendProgress,
    );
  }
}
