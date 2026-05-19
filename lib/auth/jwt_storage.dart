import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Secure persistence for JWT access + refresh tokens (iOS Keychain).
class JwtStorage {
  JwtStorage({
    FlutterSecureStorage? storage,
    @visibleForTesting Map<String, String>? memory,
  })  : _memory = memory,
        _storage = storage ??
            const FlutterSecureStorage(
              iOptions: IOSOptions(
                accessibility: KeychainAccessibility.first_unlock_this_device,
                synchronizable: false,
              ),
            );

  static const _accessKey = 'jwt_access_token';
  static const _refreshKey = 'jwt_refresh_token';

  final Map<String, String>? _memory;
  final FlutterSecureStorage? _storage;

  Future<void> save({
    required String access,
    required String refresh,
  }) async {
    if (_memory != null) {
      _memory[_accessKey] = access;
      _memory[_refreshKey] = refresh;
      return;
    }
    await _storage!.write(key: _accessKey, value: access);
    await _storage.write(key: _refreshKey, value: refresh);
  }

  Future<({String access, String refresh})?> read() async {
    final access = await _read(_accessKey);
    final refresh = await _read(_refreshKey);
    if (access == null ||
        access.isEmpty ||
        refresh == null ||
        refresh.isEmpty) {
      return null;
    }
    return (access: access, refresh: refresh);
  }

  Future<bool> hasRefreshToken() async {
    final refresh = await _read(_refreshKey);
    return refresh != null && refresh.isNotEmpty;
  }

  Future<void> clear() async {
    if (_memory != null) {
      _memory
        ..remove(_accessKey)
        ..remove(_refreshKey);
      return;
    }
    await _storage!.delete(key: _accessKey);
    await _storage.delete(key: _refreshKey);
  }

  Future<String?> _read(String key) async {
    if (_memory != null) {
      return _memory[key];
    }
    return _storage!.read(key: key);
  }
}
