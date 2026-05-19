import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:xframe_mobile/api/priceframe_client.dart';
import 'package:xframe_mobile/auth/auth_failure.dart';
import 'package:xframe_mobile/auth/auth_repository.dart';
import 'package:xframe_mobile/auth/jwt_storage.dart';
import 'package:xframe_mobile/auth/token_session.dart';

class _MockDio extends Mock implements Dio {}

void main() {
  late _MockDio dio;
  late TokenSession session;
  late JwtStorage storage;

  setUp(() {
    dio = _MockDio();
    session = TokenSession();
    storage = JwtStorage(memory: {});
  });

  AuthRepository repository() => AuthRepository(
        authlessClient: PriceframeClient(dio),
        session: session,
        jwtStorage: storage,
      );

  group('AuthRepository.login', () {
    test('returns tokens and persists on success', () async {
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
        ),
      ).thenAnswer(
        (_) async => Response<Map<String, dynamic>>(
          data: {
            'access_token': 'at',
            'refresh_token': 'rt',
            'access_expires_in': 3600,
            'refresh_expires_in': 2592000,
          },
          requestOptions: RequestOptions(path: '/api/auth/login'),
          statusCode: 200,
        ),
      );

      final tokens = await repository().login(
        email: 'user@example.com',
        password: 'secret',
      );

      expect(tokens.accessToken, 'at');
      expect(session.accessToken, 'at');
      expect((await storage.read())?.refresh, 'rt');
    });

    test('maps 401 to InvalidCredentials', () async {
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
        ),
      ).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: '/api/auth/login'),
          response: Response(
            requestOptions: RequestOptions(path: '/api/auth/login'),
            statusCode: 401,
          ),
        ),
      );

      await expectLater(
        repository().login(email: 'a@b.com', password: 'wrong'),
        throwsA(isA<InvalidCredentials>()),
      );
    });
  });

  group('AuthRepository.refreshTokens', () {
    test('rotates tokens in session and storage', () async {
      session.refreshToken = 'old-refresh';
      when(
        () => dio.post<Map<String, dynamic>>(
          any(),
          data: any(named: 'data'),
        ),
      ).thenAnswer(
        (_) async => Response<Map<String, dynamic>>(
          data: {
            'access_token': 'new-at',
            'refresh_token': 'new-rt',
            'access_expires_in': 3600,
            'refresh_expires_in': 2592000,
          },
          requestOptions: RequestOptions(path: '/api/auth/refresh'),
          statusCode: 200,
        ),
      );

      final tokens = await repository().refreshTokens();
      expect(tokens.accessToken, 'new-at');
      expect((await storage.read())?.refresh, 'new-rt');
    });
  });
}
