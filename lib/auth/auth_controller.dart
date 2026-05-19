import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:xframe_mobile/config/env.dart';
import 'package:xframe_mobile/api/dio_provider.dart';
import 'package:xframe_mobile/auth/auth_failure.dart';
import 'package:xframe_mobile/auth/auth_providers.dart';
import 'package:xframe_mobile/auth/auth_state.dart';
import 'package:xframe_mobile/bootstrap.dart';

part 'auth_controller.g.dart';

@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  StreamSubscription<void>? _reLoginSub;

  @override
  AuthState build() {
    _reLoginSub?.cancel();
    _reLoginSub = ref.read(reLoginNotifierProvider).stream.listen((_) {
      unawaited(_handleReLogin());
    });

    ref.onDispose(() => _reLoginSub?.cancel());

    if (_authBypassEnabled) {
      return const AuthState.authenticated();
    }

    Future.microtask(_bootstrap);
    return const AuthState.authenticating();
  }

  /// Debug-only: enter the app without PriceFRAME credentials.
  void devBypassLogin() {
    assert(kDebugMode, 'devBypassLogin is only available in debug builds');
    state = const AuthState.authenticated();
  }

  static bool get _authBypassEnabled =>
      kDebugMode && (Env.bypassAuth || Env.prototypeMode);

  Future<void> _bootstrap() async {
    if (_authBypassEnabled) {
      state = const AuthState.authenticated();
      return;
    }
    final storage = ref.read(jwtStorageProvider);
    final hasRefresh = await storage.hasRefreshToken();
    if (!hasRefresh) {
      state = const AuthState.unauthenticated();
      return;
    }

    final gate = ref.read(biometricGateProvider);
    final unlocked = await gate.unlock(reason: 'Unlock xFRAME');
    if (!unlocked) {
      state = const AuthState.unauthenticated();
      return;
    }

    state = const AuthState.authenticating();
    try {
      final repository = ref.read(authRepositoryProvider);
      await repository.loadPersistedSession();
      if (!ref.read(tokenSessionProvider).hasRefresh) {
        state = const AuthState.unauthenticated();
        return;
      }
      await repository.refreshTokens();
      state = const AuthState.authenticated();
    } on AuthFailure catch (e, st) {
      log.w('Auth bootstrap failed', error: e, stackTrace: st);
      await ref.read(authRepositoryProvider).clearLocalSession();
      state = const AuthState.unauthenticated();
    } on Exception catch (e, st) {
      log.w('Auth bootstrap error', error: e, stackTrace: st);
      await ref.read(authRepositoryProvider).clearLocalSession();
      state = const AuthState.unauthenticated();
    }
  }

  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    state = const AuthState.authenticating();
    try {
      await ref.read(authRepositoryProvider).login(
            email: email.trim(),
            password: password,
          );
      state = const AuthState.authenticated();
    } on AuthFailure {
      state = const AuthState.unauthenticated();
      rethrow;
    } on Exception catch (e, st) {
      log.e('signIn failed', error: e, stackTrace: st);
      state = const AuthState.unauthenticated();
      throw const AuthFailure.unknown();
    }
  }

  Future<void> signOut() async {
    state = const AuthState.authenticating();
    await ref.read(authRepositoryProvider).logout();
    state = const AuthState.unauthenticated();
  }

  Future<void> _handleReLogin() async {
    await ref.read(authRepositoryProvider).clearLocalSession();
    state = const AuthState.unauthenticated();
  }
}
