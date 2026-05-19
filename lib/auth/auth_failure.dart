import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_failure.freezed.dart';

/// Typed auth errors surfaced to the UI layer.
@freezed
sealed class AuthFailure with _$AuthFailure implements Exception {
  const factory AuthFailure.invalidCredentials() = InvalidCredentials;

  const factory AuthFailure.network({String? message}) = NetworkError;

  const factory AuthFailure.refreshFailed() = RefreshFailed;

  const factory AuthFailure.biometricRequired() = BiometricRequired;

  const factory AuthFailure.unknown({String? message}) = UnknownAuthFailure;
}
