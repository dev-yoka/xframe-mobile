import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.freezed.dart';

/// High-level auth status for routing and UI.
@freezed
class AuthState with _$AuthState {
  const factory AuthState.unauthenticated() = AuthUnauthenticated;

  const factory AuthState.authenticating() = AuthAuthenticating;

  const factory AuthState.authenticated() = AuthAuthenticated;

  const factory AuthState.refreshing() = AuthRefreshing;
}
