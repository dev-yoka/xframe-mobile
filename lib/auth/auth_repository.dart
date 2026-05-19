import 'package:xframe_mobile/api/priceframe_client.dart';
import 'package:xframe_mobile/api/xf_api_exception.dart';
import 'package:xframe_mobile/auth/auth_failure.dart';
import 'package:xframe_mobile/auth/auth_tokens.dart';
import 'package:xframe_mobile/auth/jwt_storage.dart';
import 'package:xframe_mobile/auth/token_session.dart';

/// PriceFRAME auth endpoints (delta-PR #3) via [PriceframeClient].
class AuthRepository {
  AuthRepository({
    required PriceframeClient authlessClient,
    required TokenSession session,
    required JwtStorage jwtStorage,
  })  : _client = authlessClient,
        _session = session,
        _jwtStorage = jwtStorage;

  final PriceframeClient _client;
  final TokenSession _session;
  final JwtStorage _jwtStorage;

  Future<AuthTokens> login({
    required String email,
    required String password,
  }) async {
    try {
      final tokens = await _client.login(email: email, password: password);
      await _persist(tokens);
      return tokens;
    } on XfApiException catch (e) {
      throw _mapApi(e);
    }
  }

  Future<AuthTokens> refreshTokens() async {
    final refresh = _session.refreshToken;
    if (refresh == null || refresh.isEmpty) {
      throw const AuthFailure.refreshFailed();
    }
    try {
      final tokens = await _client.refresh(refreshToken: refresh);
      await _persist(tokens);
      return tokens;
    } on XfApiException catch (e) {
      if (e is XfApiUnauthorized) {
        throw const AuthFailure.refreshFailed();
      }
      throw _mapApi(e);
    }
  }

  Future<void> logout() async {
    try {
      await _client.logout(
        refreshToken: _session.refreshToken,
        accessToken: _session.accessToken,
      );
    } on XfApiException {
      // Best-effort — still clear local session.
    } finally {
      await clearLocalSession();
    }
  }

  Future<void> revokeAll() async {
    try {
      await _client.revokeAll(accessToken: _session.accessToken);
    } finally {
      await clearLocalSession();
    }
  }

  Future<void> clearLocalSession() async {
    _session.clear();
    await _jwtStorage.clear();
  }

  Future<void> loadPersistedSession() async {
    final stored = await _jwtStorage.read();
    if (stored == null) {
      _session.clear();
      return;
    }
    _session
      ..accessToken = stored.access
      ..refreshToken = stored.refresh;
  }

  Future<void> _persist(AuthTokens tokens) async {
    _session
      ..accessToken = tokens.accessToken
      ..refreshToken = tokens.refreshToken;
    await _jwtStorage.save(
      access: tokens.accessToken,
      refresh: tokens.refreshToken,
    );
  }

  AuthFailure _mapApi(XfApiException error) {
    return error.when(
      unauthorized: (_) => const AuthFailure.invalidCredentials(),
      forbidden: (_) => const AuthFailure.invalidCredentials(),
      notFound: (message) => AuthFailure.unknown(message: message),
      conflict: (message) => AuthFailure.unknown(message: message),
      validation: (message, _) => AuthFailure.unknown(message: message),
      network: (message) => AuthFailure.network(message: message),
      server: (_, message) => AuthFailure.unknown(message: message),
      unknown: (message) => AuthFailure.unknown(message: message),
    );
  }
}
