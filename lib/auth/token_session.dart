/// In-memory session tokens used by Dio interceptors.
///
/// Refresh token is only loaded from secure storage after biometrics succeed.
class TokenSession {
  String? accessToken;
  String? refreshToken;

  bool get hasAccess => accessToken != null && accessToken!.isNotEmpty;

  bool get hasRefresh => refreshToken != null && refreshToken!.isNotEmpty;

  void clear() {
    accessToken = null;
    refreshToken = null;
  }
}
