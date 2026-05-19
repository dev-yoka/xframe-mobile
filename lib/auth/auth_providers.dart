import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:xframe_mobile/auth/biometric_gate.dart';
import 'package:xframe_mobile/auth/jwt_storage.dart';

part 'auth_providers.g.dart';

@Riverpod(keepAlive: true)
JwtStorage jwtStorage(JwtStorageRef ref) => JwtStorage();

@Riverpod(keepAlive: true)
BiometricGate biometricGate(BiometricGateRef ref) => BiometricGate();
