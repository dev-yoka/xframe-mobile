import 'package:dio/dio.dart';
import 'package:xframe_mobile/api/api_error_mapper.dart';
import 'package:xframe_mobile/api/xf_api_exception.dart';
import 'package:xframe_mobile/auth/auth_tokens.dart';

/// Auth endpoints from `openapi/priceframe.yaml` (delta-PR #3).
class PriceframeAuthApi {
  PriceframeAuthApi(this._dio);

  final Dio _dio;

  Future<AuthTokens> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/api/auth/login',
        data: <String, String>{
          'email': email,
          'password': password,
        },
      );
      return _parseTokens(response.data);
    } on DioException catch (e) {
      throw mapDioToXfApiException(e);
    }
  }

  Future<AuthTokens> refresh({required String refreshToken}) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/api/auth/refresh',
        data: <String, String>{'refresh_token': refreshToken},
      );
      return _parseTokens(response.data);
    } on DioException catch (e) {
      throw mapDioToXfApiException(e);
    }
  }

  Future<void> logout({String? refreshToken, String? accessToken}) async {
    try {
      await _dio.post<void>(
        '/api/auth/logout',
        data: refreshToken == null
            ? null
            : <String, String>{'refresh_token': refreshToken},
        options: accessToken == null
            ? null
            : Options(headers: {'Authorization': 'Bearer $accessToken'}),
      );
    } on DioException catch (e) {
      throw mapDioToXfApiException(e);
    }
  }

  Future<void> revokeAll({String? accessToken}) async {
    try {
      await _dio.post<void>(
        '/api/auth/revoke-all',
        options: accessToken == null
            ? null
            : Options(headers: {'Authorization': 'Bearer $accessToken'}),
      );
    } on DioException catch (e) {
      throw mapDioToXfApiException(e);
    }
  }

  AuthTokens _parseTokens(Map<String, dynamic>? data) {
    if (data == null) {
      throw const XfApiException.unknown(message: 'Empty auth response');
    }
    return AuthTokens.fromJson(data);
  }
}
