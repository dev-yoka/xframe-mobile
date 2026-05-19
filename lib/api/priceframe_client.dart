import 'package:dio/dio.dart';
import 'package:xframe_mobile/api/generated/priceframe/priceframe_auth_api.dart';
import 'package:xframe_mobile/auth/auth_tokens.dart';

/// Thin wrapper over PriceFRAME HTTP APIs (`openapi/priceframe.yaml`).
class PriceframeClient {
  PriceframeClient(Dio dio) : _auth = PriceframeAuthApi(dio);

  final PriceframeAuthApi _auth;

  PriceframeAuthApi get auth => _auth;

  Future<AuthTokens> login({
    required String email,
    required String password,
  }) =>
      _auth.login(email: email, password: password);

  Future<AuthTokens> refresh({required String refreshToken}) =>
      _auth.refresh(refreshToken: refreshToken);

  Future<void> logout({String? refreshToken, String? accessToken}) =>
      _auth.logout(refreshToken: refreshToken, accessToken: accessToken);

  Future<void> revokeAll({String? accessToken}) =>
      _auth.revokeAll(accessToken: accessToken);
}
