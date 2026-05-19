import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:xframe_mobile/api/xf_api_exception.dart';
import 'package:xframe_mobile/api/xframe_agent_client.dart';

class _MockDio extends Mock implements Dio {}

void main() {
  late _MockDio dio;

  setUp(() {
    dio = _MockDio();
  });

  test('getHealth parses health response', () async {
    when(() => dio.get<Map<String, dynamic>>(any())).thenAnswer(
      (_) async => Response<Map<String, dynamic>>(
        data: {
          'status': 'ok',
          'checks': {
            'database': {'status': 'ok'},
          },
        },
        requestOptions: RequestOptions(path: '/api/v1/agent/health'),
        statusCode: 200,
      ),
    );

    final health = await XframeAgentClient(dio).getHealth();

    expect(health.status, 'ok');
    expect(health.checks['database']?.status, 'ok');
  });

  test('getHealth maps 401 to XfApiUnauthorized', () async {
    when(() => dio.get<Map<String, dynamic>>(any())).thenThrow(
      DioException(
        requestOptions: RequestOptions(path: '/api/v1/agent/health'),
        response: Response(
          requestOptions: RequestOptions(path: '/api/v1/agent/health'),
          statusCode: 401,
        ),
      ),
    );

    await expectLater(
      XframeAgentClient(dio).getHealth(),
      throwsA(isA<XfApiUnauthorized>()),
    );
  });
}
