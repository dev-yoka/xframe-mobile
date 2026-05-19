import 'package:xframe_mobile/auth/auth_failure.dart';

extension AuthFailureMessage on AuthFailure {
  String get userMessage => when(
        invalidCredentials: () => 'Email or password is incorrect.',
        network: (message) =>
            message ?? 'Network error. Check your connection and try again.',
        refreshFailed: () => 'Your session expired. Please sign in again.',
        biometricRequired: () => 'Biometric unlock is required.',
        unknown: (message) => message ?? 'Something went wrong. Try again.',
      );
}
