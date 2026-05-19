/// Models aligned with `openapi/xframe_agent.yaml`.
library;

import 'dart:convert';

// --- Health (shipped in agent v0.1.0) ---

class ComponentHealth {
  const ComponentHealth({
    required this.status,
    this.detail,
  });

  factory ComponentHealth.fromJson(Map<String, dynamic> json) {
    return ComponentHealth(
      status: json['status'] as String,
      detail: json['detail'] as String?,
    );
  }

  final String status;
  final String? detail;

  Map<String, dynamic> toJson() => {
        'status': status,
        if (detail != null) 'detail': detail,
      };
}

class HealthResponse {
  const HealthResponse({
    required this.status,
    this.checks = const {},
  });

  factory HealthResponse.fromJson(Map<String, dynamic> json) {
    final rawChecks = json['checks'];
    final checks = <String, ComponentHealth>{};
    if (rawChecks is Map) {
      for (final entry in rawChecks.entries) {
        checks[entry.key.toString()] = ComponentHealth.fromJson(
          Map<String, dynamic>.from(entry.value as Map),
        );
      }
    }
    return HealthResponse(
      status: json['status'] as String? ?? 'ok',
      checks: checks,
    );
  }

  final String status;
  final Map<String, ComponentHealth> checks;

  Map<String, dynamic> toJson() => {
        'status': status,
        'checks': checks.map((k, v) => MapEntry(k, v.toJson())),
      };
}

// --- Conversations (contract for Phase 4+) ---

class ContentBlock {
  const ContentBlock({
    required this.type,
    this.text,
  });

  factory ContentBlock.fromJson(Map<String, dynamic> json) {
    return ContentBlock(
      type: json['type'] as String,
      text: json['text'] as String?,
    );
  }

  final String type;
  final String? text;

  Map<String, dynamic> toJson() => {
        'type': type,
        if (text != null) 'text': text,
      };

  static ContentBlock textBlock(String text) =>
      ContentBlock(type: 'text', text: text);
}

class Conversation {
  const Conversation({
    required this.id,
    required this.updatedAt,
    this.title,
    this.isPinned = false,
    this.isArchived = false,
  });

  factory Conversation.fromJson(Map<String, dynamic> json) {
    return Conversation(
      id: json['id'] as String,
      title: json['title'] as String?,
      isPinned: json['is_pinned'] as bool? ?? false,
      isArchived: json['is_archived'] as bool? ?? false,
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  final String id;
  final String? title;
  final bool isPinned;
  final bool isArchived;
  final DateTime updatedAt;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'is_pinned': isPinned,
        'is_archived': isArchived,
        'updated_at': updatedAt.toUtc().toIso8601String(),
      };
}

class AgentMessage {
  const AgentMessage({
    required this.id,
    required this.role,
    required this.seq,
    required this.createdAt,
    this.content = const [],
  });

  factory AgentMessage.fromJson(Map<String, dynamic> json) {
    final rawContent = json['content'];
    final blocks = <ContentBlock>[];
    if (rawContent is List) {
      for (final item in rawContent) {
        blocks.add(
          ContentBlock.fromJson(Map<String, dynamic>.from(item as Map)),
        );
      }
    }
    return AgentMessage(
      id: json['id'] as String,
      role: json['role'] as String,
      seq: json['seq'] as int,
      createdAt: DateTime.parse(json['created_at'] as String),
      content: blocks,
    );
  }

  final String id;
  final String role;
  final int seq;
  final DateTime createdAt;
  final List<ContentBlock> content;

  String get plainText {
    final buffer = StringBuffer();
    for (final block in content) {
      if (block.type == 'text' && block.text != null) {
        buffer.write(block.text);
      }
    }
    return buffer.toString();
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'role': role,
        'seq': seq,
        'created_at': createdAt.toUtc().toIso8601String(),
        'content': content.map((b) => b.toJson()).toList(),
      };

  /// Compact JSON stored in Drift `content_json`.
  String toContentJson() => jsonEncode({'text': plainText});
}

class ConversationListResponse {
  const ConversationListResponse({
    required this.items,
    this.nextCursor,
  });

  factory ConversationListResponse.fromJson(Map<String, dynamic> json) {
    final rawItems = json['items'] as List<dynamic>? ?? [];
    return ConversationListResponse(
      items: rawItems
          .map(
            (e) => Conversation.fromJson(Map<String, dynamic>.from(e as Map)),
          )
          .toList(),
      nextCursor: json['next_cursor'] as String?,
    );
  }

  final List<Conversation> items;
  final String? nextCursor;
}

class ConversationDetailResponse {
  const ConversationDetailResponse({
    required this.conversation,
    required this.messages,
  });

  factory ConversationDetailResponse.fromJson(Map<String, dynamic> json) {
    final rawMessages = json['messages'] as List<dynamic>? ?? [];
    return ConversationDetailResponse(
      conversation: Conversation.fromJson(
        Map<String, dynamic>.from(json['conversation'] as Map),
      ),
      messages: rawMessages
          .map(
            (e) => AgentMessage.fromJson(Map<String, dynamic>.from(e as Map)),
          )
          .toList(),
    );
  }

  final Conversation conversation;
  final List<AgentMessage> messages;
}

class CreateConversationRequest {
  const CreateConversationRequest({this.title});

  final String? title;

  Map<String, dynamic> toJson() => {
        if (title != null) 'title': title,
      };
}

class OutboundMessage {
  const OutboundMessage({
    required this.role,
    required this.content,
  });

  final String role;
  final List<ContentBlock> content;

  Map<String, dynamic> toJson() => {
        'role': role,
        'content': content.map((b) => b.toJson()).toList(),
      };
}

class StartRunRequest {
  const StartRunRequest({required this.messages});

  final List<OutboundMessage> messages;

  Map<String, dynamic> toJson() => {
        'messages': messages.map((m) => m.toJson()).toList(),
      };
}

class StartRunResponse {
  const StartRunResponse({
    required this.runId,
    this.conversationId,
  });

  factory StartRunResponse.fromJson(Map<String, dynamic> json) {
    return StartRunResponse(
      runId: json['run_id'] as String,
      conversationId: json['conversation_id'] as String?,
    );
  }

  final String runId;
  final String? conversationId;
}
