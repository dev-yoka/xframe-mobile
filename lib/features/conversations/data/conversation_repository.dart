import 'dart:convert';

import 'package:ulid/ulid.dart';
import 'package:xframe_mobile/api/generated/xframe_agent/models.dart';
import 'package:xframe_mobile/api/xframe_agent_client.dart';
import 'package:xframe_mobile/api/xf_api_exception.dart';
import 'package:xframe_mobile/db/drift_database.dart';

/// Syncs agent conversations with the local Drift cache.
class ConversationRepository {
  ConversationRepository({
    required XframeAgentClient client,
    required XframeDatabase database,
  })  : _client = client,
        _db = database;

  final XframeAgentClient _client;
  final XframeDatabase _db;

  /// Loads from network when possible; always returns cache (may be stale).
  Future<List<CachedConversation>> syncConversations({String? since}) async {
    try {
      final response = await _client.listConversations(since: since);
      for (final item in response.items) {
        if (item.isArchived) continue;
        await _db.upsertConversation(
          id: item.id,
          title: item.title,
          isPinned: item.isPinned,
          isArchived: item.isArchived,
          updatedAt: item.updatedAt,
          payloadJson: jsonEncode(item.toJson()),
        );
      }
    } on XfApiException {
      rethrow;
    }

    return _db.listCachedConversations();
  }

  Future<List<CachedConversation>> cachedConversations() {
    return _db.listCachedConversations();
  }

  Future<ConversationDetailResponse> fetchConversationDetail(
    String conversationId,
  ) async {
    final detail = await _client.getConversation(conversationId);
    await _cacheDetail(detail);
    return detail;
  }

  /// Network fetch with cache fallback for offline read.
  Future<({Conversation conversation, List<AgentMessage> messages})>
      loadConversation(
    String conversationId,
  ) async {
    try {
      final detail = await fetchConversationDetail(conversationId);
      return (conversation: detail.conversation, messages: detail.messages);
    } on XfApiException catch (e) {
      if (e is XfApiNetwork || e is XfApiServer) {
        return _loadFromCache(conversationId);
      }
      rethrow;
    }
  }

  Future<({Conversation conversation, List<AgentMessage> messages})>
      _loadFromCache(
    String conversationId,
  ) async {
    final rows = await _db.listCachedConversations();
    final row = rows.where((r) => r.id == conversationId).firstOrNull;
    if (row == null) {
      throw const XfApiException.notFound(message: 'Conversation not in cache');
    }

    Conversation conversation;
    if (row.payloadJson != null) {
      conversation = Conversation.fromJson(
        jsonDecode(row.payloadJson!) as Map<String, dynamic>,
      );
    } else {
      conversation = Conversation(
        id: row.id,
        title: row.title,
        isPinned: row.isPinned,
        isArchived: row.isArchived,
        updatedAt: row.updatedAt,
      );
    }

    final messageRows = await _db.messagesForConversation(conversationId);
    final messages = messageRows.map(_messageFromCache).toList();
    return (conversation: conversation, messages: messages);
  }

  AgentMessage _messageFromCache(CachedMessage row) {
    final contentJson = jsonDecode(row.contentJson) as Map<String, dynamic>;
    final text = contentJson['text'] as String? ?? '';
    return AgentMessage(
      id: row.id,
      role: row.role,
      seq: row.seq,
      createdAt: row.createdAt,
      content: [ContentBlock.textBlock(text)],
    );
  }

  Future<Conversation> createConversation({String? title}) async {
    final created = await _client.createConversation(title: title);
    await _db.upsertConversation(
      id: created.id,
      title: created.title,
      isPinned: created.isPinned,
      isArchived: created.isArchived,
      updatedAt: created.updatedAt,
      payloadJson: jsonEncode(created.toJson()),
    );
    return created;
  }

  Future<StartRunResponse> startRun({
    required String conversationId,
    required String userText,
  }) {
    final idempotencyKey = Ulid().toString();
    return _client.startRun(
      conversationId: conversationId,
      idempotencyKey: idempotencyKey,
      body: StartRunRequest(
        messages: [
          OutboundMessage(
            role: 'user',
            content: [ContentBlock.textBlock(userText)],
          ),
        ],
      ),
    );
  }

  Future<void> persistAssistantMessage({
    required String conversationId,
    required String messageId,
    required int seq,
    required String text,
    DateTime? createdAt,
  }) {
    return _db.upsertCachedMessage(
      id: messageId,
      conversationId: conversationId,
      seq: seq,
      role: 'assistant',
      contentJson: jsonEncode({'text': text}),
      createdAt: createdAt ?? DateTime.now().toUtc(),
    );
  }

  Future<void> persistUserMessage({
    required String conversationId,
    required String messageId,
    required int seq,
    required String text,
    DateTime? createdAt,
  }) {
    return _db.upsertCachedMessage(
      id: messageId,
      conversationId: conversationId,
      seq: seq,
      role: 'user',
      contentJson: jsonEncode({'text': text}),
      createdAt: createdAt ?? DateTime.now().toUtc(),
    );
  }

  Future<void> _cacheDetail(ConversationDetailResponse detail) async {
    final conv = detail.conversation;
    await _db.upsertConversation(
      id: conv.id,
      title: conv.title,
      isPinned: conv.isPinned,
      isArchived: conv.isArchived,
      updatedAt: conv.updatedAt,
      payloadJson: jsonEncode(conv.toJson()),
    );
    for (final message in detail.messages) {
      await _db.upsertCachedMessage(
        id: message.id,
        conversationId: conv.id,
        seq: message.seq,
        role: message.role,
        contentJson: message.toContentJson(),
        createdAt: message.createdAt,
      );
    }
  }
}
