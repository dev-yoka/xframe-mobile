import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:xframe_mobile/api/auth_interceptor.dart';
import 'package:xframe_mobile/api/logging_interceptor.dart';
import 'package:xframe_mobile/api/priceframe_client.dart';
import 'package:xframe_mobile/auth/auth_providers.dart';
import 'package:xframe_mobile/auth/auth_repository.dart';
import 'package:xframe_mobile/auth/re_login_notifier.dart';
import 'package:xframe_mobile/auth/token_session.dart';
import 'package:xframe_mobile/config/env.dart';

part 'dio_provider.g.dart';

@Riverpod(keepAlive: true)
TokenSession tokenSession(TokenSessionRef ref) => TokenSession();

@Riverpod(keepAlive: true)
ReLoginNotifier reLoginNotifier(ReLoginNotifierRef ref) {
  final notifier = ReLoginNotifier();
  ref.onDispose(notifier.dispose);
  return notifier;
}

Dio _baseDio(String baseUrl) {
  return Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 30),
      headers: const {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
    ),
  );
}

@Riverpod(keepAlive: true)
Dio priceframeAuthlessDio(PriceframeAuthlessDioRef ref) {
  final dio = _baseDio(Env.priceframeBaseUrl);
  if (kDebugMode) {
    dio.interceptors.add(LoggingInterceptor());
  }
  return dio;
}

@Riverpod(keepAlive: true)
AuthRepository authRepository(AuthRepositoryRef ref) {
  return AuthRepository(
    authlessClient: PriceframeClient(ref.watch(priceframeAuthlessDioProvider)),
    session: ref.watch(tokenSessionProvider),
    jwtStorage: ref.watch(jwtStorageProvider),
  );
}

@Riverpod(keepAlive: true)
Dio priceframeDio(PriceframeDioRef ref) {
  final dio = _baseDio(Env.priceframeBaseUrl);
  final session = ref.watch(tokenSessionProvider);
  final repository = ref.watch(authRepositoryProvider);
  final reLogin = ref.watch(reLoginNotifierProvider);

  dio.interceptors.add(
    AuthInterceptor(
      session: session,
      authRepository: repository,
      reLoginNotifier: reLogin,
      dio: dio,
    ),
  );
  if (kDebugMode) {
    dio.interceptors.add(LoggingInterceptor());
  }
  return dio;
}

@Riverpod(keepAlive: true)
Dio xframeAgentDio(XframeAgentDioRef ref) {
  final dio = _baseDio(Env.xframeAgentBaseUrl);
  final session = ref.watch(tokenSessionProvider);
  final repository = ref.watch(authRepositoryProvider);
  final reLogin = ref.watch(reLoginNotifierProvider);

  dio.interceptors.add(
    AuthInterceptor(
      session: session,
      authRepository: repository,
      reLoginNotifier: reLogin,
      dio: dio,
    ),
  );
  if (kDebugMode) {
    dio.interceptors.add(LoggingInterceptor());
  }
  return dio;
}
