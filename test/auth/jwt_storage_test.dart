import 'package:flutter_test/flutter_test.dart';
import 'package:xframe_mobile/auth/jwt_storage.dart';

void main() {
  group('JwtStorage', () {
    test('save read clear round-trip', () async {
      final memory = <String, String>{};
      final storage = JwtStorage(memory: memory);

      await storage.save(access: 'access-abc', refresh: 'refresh-xyz');
      expect(await storage.hasRefreshToken(), isTrue);

      final tokens = await storage.read();
      expect(tokens?.access, 'access-abc');
      expect(tokens?.refresh, 'refresh-xyz');

      await storage.clear();
      expect(await storage.hasRefreshToken(), isFalse);
      expect(await storage.read(), isNull);
    });
  });
}
