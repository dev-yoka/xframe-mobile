import 'package:dio/dio.dart';
import 'package:xframe_mobile/api/generated/xframe_agent/models.dart';
import 'package:xframe_mobile/api/generated/xframe_agent/xframe_agent_api.dart';

/// Thin wrapper over the xFRAME Ai Agent API (`openapi/xframe_agent.yaml`).
class XframeAgentClient {
  XframeAgentClient(Dio dio) : _api = XframeAgentApi(dio);

  final XframeAgentApi _api;

  XframeAgentApi get api => _api;

  Future<HealthResponse> getHealth() => _api.getHealth();

  Future<ConversationListResponse> listConversations({
    String? since,
    int limit = 50,
  }) =>
      _api.listConversations(since: since, limit: limit);

  Future<Conversation> createConversation({String? title}) =>
      _api.createConversation(title: title);

  Future<ConversationDetailResponse> getConversation(
    String conversationId, {
    int messageLimit = 100,
  }) =>
      _api.getConversation(conversationId, messageLimit: messageLimit);

  Future<StartRunResponse> startRun({
    required String conversationId,
    required String idempotencyKey,
    required StartRunRequest body,
  }) =>
      _api.startRun(
        conversationId: conversationId,
        idempotencyKey: idempotencyKey,
        body: body,
      );

  Future<Response<ResponseBody>> openRunStream({
    required String runId,
    String? lastEventId,
  }) =>
      _api.openRunStream(runId: runId, lastEventId: lastEventId);
}
