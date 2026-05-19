/// Environment configuration. Values are injected via `--dart-define` at
/// build time so prod, staging, and dev builds share a single binary path.
///
/// Example:
/// ```
/// flutter run \
///   --dart-define=PRICEFRAME_BASE_URL=https://priceframe.example.com \
///   --dart-define=XFRAME_AGENT_BASE_URL=https://agent.priceframe.example.com
/// ```
class Env {
  Env._();

  static const String priceframeBaseUrl = String.fromEnvironment(
    'PRICEFRAME_BASE_URL',
    defaultValue: 'http://localhost:3333',
  );

  static const String xframeAgentBaseUrl = String.fromEnvironment(
    'XFRAME_AGENT_BASE_URL',
    defaultValue: 'http://localhost:8000',
  );

  static const String sentryDsn = String.fromEnvironment('SENTRY_DSN');

  static const bool isProduction = bool.fromEnvironment(
    'IS_PRODUCTION',
    defaultValue: false,
  );

  /// Skip login and treat the session as authenticated (debug UI only).
  /// Only honored in debug builds — ignored in release/profile.
  ///
  /// ```
  /// flutter run --dart-define=BYPASS_AUTH=true
  /// ```
  static const bool bypassAuth = bool.fromEnvironment('BYPASS_AUTH');

  /// Mock data + simulated streaming; skips live agent APIs (debug only).
  ///
  /// ```
  /// flutter run --dart-define=PROTOTYPE_MODE=true
  /// ```
  static const bool prototypeMode = bool.fromEnvironment('PROTOTYPE_MODE');
}
