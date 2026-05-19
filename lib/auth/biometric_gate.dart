import 'package:local_auth/local_auth.dart';
import 'package:xframe_mobile/bootstrap.dart';

/// Gates reading the refresh token behind Face ID / Touch ID when available.
class BiometricGate {
  BiometricGate({LocalAuthentication? auth})
      : _auth = auth ?? LocalAuthentication();

  final LocalAuthentication _auth;

  /// Returns `true` when the user passed biometrics or the device has none enrolled.
  Future<bool> unlock({required String reason}) async {
    try {
      final canCheck = await _auth.canCheckBiometrics;
      final isSupported = await _auth.isDeviceSupported();
      if (!canCheck || !isSupported) {
        log.d('BiometricGate: no biometrics — allowing pass-through');
        return true;
      }

      final enrolled = await _auth.getAvailableBiometrics();
      if (enrolled.isEmpty) {
        log.d('BiometricGate: none enrolled — allowing pass-through');
        return true;
      }

      return _auth.authenticate(
        localizedReason: reason,
        options: const AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: true,
        ),
      );
    } on Exception catch (e, st) {
      log.w('BiometricGate: authentication failed', error: e, stackTrace: st);
      return false;
    }
  }
}
