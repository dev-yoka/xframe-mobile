import 'package:dio/dio.dart';
import 'package:xframe_mobile/api/api_error_mapper.dart';
import 'package:xframe_mobile/api/generated/xframe_agent/models.dart';
import 'package:xframe_mobile/api/xf_api_exception.dart';

/// HTTP facade for xFRAME Ai Agent (`openapi/xframe_agent.yaml`).
class XframeAgentApi {
  XframeAgentApi(this._dio);

  final Dio _dio;

  Future<HealthResponse> getHealth() async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/api/v1/agent/health',
      );
      final data = response.data;
      if (data == null) {
        throw const XfApiException.unknown(message: 'Empty health response');
      }
      return HealthResponse.fromJson(data);
    } on DioException catch (e) {
      throw mapDioToXfApiException(e);
    }
  }

  Future<ConversationListResponse> listConversations({
    String? since,
    int limit = 50,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/api/v1/agent/conversations',
        queryParameters: {
          if (since != null) 'since': since,
          'limit': limit,
        },
      );
      final data = response.data;
      if (data == null) {
        throw const XfApiException.unknown(
          message: 'Empty conversations list response',
        );
      }
      return ConversationListResponse.fromJson(data);
    } on DioException catch (e) {
      throw mapDioToXfApiException(e);
    }
  }

  Future<Conversation> createConversation({
    String? title,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/api/v1/agent/conversations',
        data: CreateConversationRequest(title: title).toJson(),
      );
      final data = response.data;
      if (data == null) {
        throw const XfApiException.unknown(
          message: 'Empty create conversation response',
        );
      }
      return Conversation.fromJson(data);
    } on DioException catch (e) {
      throw mapDioToXfApiException(e);
    }
  }

  Future<ConversationDetailResponse> getConversation(
    String conversationId, {
    int messageLimit = 100,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/api/v1/agent/conversations/$conversationId',
        queryParameters: {'message_limit': messageLimit},
      );
      final data = response.data;
      if (data == null) {
        throw const XfApiException.unknown(
          message: 'Empty conversation detail response',
        );
      }
      return ConversationDetailResponse.fromJson(data);
    } on DioException catch (e) {
      throw mapDioToXfApiException(e);
    }
  }

  Future<StartRunResponse> startRun({
    required String conversationId,
    required String idempotencyKey,
    required StartRunRequest body,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/api/v1/agent/conversations/$conversationId/runs',
        data: body.toJson(),
        options: Options(
          headers: {'Idempotency-Key': idempotencyKey},
          validateStatus: (status) =>
              status != null && (status == 202 || status < 300),
        ),
      );
      final data = response.data;
      if (data == null) {
        throw const XfApiException.unknown(message: 'Empty start run response');
      }
      return StartRunResponse.fromJson(data);
    } on DioException catch (e) {
      throw mapDioToXfApiException(e);
    }
  }

  /// Opens the SSE stream for a run. Caller owns cancelling the subscription.
  Future<Response<ResponseBody>> openRunStream({
    required String runId,
    String? lastEventId,
  }) async {
    try {
      return _dio.get<ResponseBody>(
        '/api/v1/agent/runs/$runId/stream',
        queryParameters: {
          if (lastEventId != null) 'last_event_id': lastEventId,
        },
        options: Options(
          responseType: ResponseType.stream,
          headers: {
            'Accept': 'text/event-stream',
            if (lastEventId != null) 'Last-Event-ID': lastEventId,
          },
          receiveTimeout: Duration.zero,
        ),
      );
    } on DioException catch (e) {
      throw mapDioToXfApiException(e);
    }
  }
}
