import 'package:flutter_test/flutter_test.dart';
import 'package:local_auth/local_auth.dart';
import 'package:local_auth_platform_interface/local_auth_platform_interface.dart';
import 'package:xframe_mobile/auth/biometric_gate.dart';

class _FakeLocalAuth implements LocalAuthentication {
  _FakeLocalAuth({
    this.canCheckBiometricsResult = false,
    this.availableBiometrics = const [],
  });

  final bool canCheckBiometricsResult;
  final List<BiometricType> availableBiometrics;

  @override
  Future<bool> get canCheckBiometrics async => canCheckBiometricsResult;

  @override
  Future<bool> isDeviceSupported() async => true;

  @override
  Future<List<BiometricType>> getAvailableBiometrics() async =>
      availableBiometrics;

  @override
  Future<bool> authenticate({
    required String localizedReason,
    Iterable<AuthMessages> authMessages = const <AuthMessages>[],
    AuthenticationOptions options = const AuthenticationOptions(),
  }) async =>
      true;

  @override
  Future<bool> stopAuthentication() async => false;
}

void main() {
  test('passes through when biometrics are unavailable', () async {
    final gate = BiometricGate(
      auth: _FakeLocalAuth(canCheckBiometricsResult: false),
    );
    expect(await gate.unlock(reason: 'test'), isTrue);
  });

  test('passes through when none enrolled', () async {
    final gate = BiometricGate(
      auth: _FakeLocalAuth(
        canCheckBiometricsResult: true,
        availableBiometrics: const [],
      ),
    );
    expect(await gate.unlock(reason: 'test'), isTrue);
  });
}
