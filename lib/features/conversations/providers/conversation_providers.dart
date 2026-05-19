import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:xframe_mobile/api/agent_event.dart';
import 'package:xframe_mobile/api/api_providers.dart';
import 'package:xframe_mobile/api/generated/xframe_agent/models.dart';
import 'package:xframe_mobile/api/sse_consumer.dart';
import 'package:xframe_mobile/api/xf_api_exception.dart';
import 'package:xframe_mobile/db/database_provider.dart';
import 'package:xframe_mobile/db/drift_database.dart';
import 'package:ulid/ulid.dart';
import 'package:xframe_mobile/config/prototype_config.dart';
import 'package:xframe_mobile/features/conversations/data/conversation_repository.dart';
import 'package:xframe_mobile/prototype/fixtures/conversation_fixtures.dart';

part 'conversation_providers.g.dart';

@Riverpod(keepAlive: true)
ConversationRepository conversationRepository(ConversationRepositoryRef ref) {
  return ConversationRepository(
    client: ref.watch(xframeAgentClientProvider),
    database: ref.watch(xframeDatabaseProvider),
  );
}

@Riverpod(keepAlive: true)
SseConsumer sseConsumer(SseConsumerRef ref) {
  final consumer = SseConsumer(
    api: ref.watch(xframeAgentClientProvider).api,
  )..attachLifecycle();
  ref.onDispose(consumer.dispose);
  return consumer;
}

@riverpod
class ConversationsList extends _$ConversationsList {
  @override
  Future<List<CachedConversation>> build() async {
    if (PrototypeConfig.isEnabled) {
      await Future<void>.delayed(const Duration(milliseconds: 350));
      return ConversationFixtures.cachedConversations()
          .where((c) => !c.isArchived)
          .toList();
    }
    final repo = ref.watch(conversationRepositoryProvider);
    try {
      return await repo.syncConversations();
    } on XfApiException {
      final cached = await repo.cachedConversations();
      if (cached.isNotEmpty) {
        return cached.where((c) => !c.isArchived).toList();
      }
      rethrow;
    }
  }

  Future<String> createConversation({String? title}) async {
    if (PrototypeConfig.isEnabled) {
      final id = Ulid().toString();
      PrototypeStore.addConversation(
        CachedConversation(
          id: id,
          title: title?.trim().isNotEmpty == true ? title!.trim() : 'New chat',
          isPinned: false,
          isArchived: false,
          updatedAt: DateTime.now().toUtc(),
        ),
      );
      ref.invalidateSelf();
      return id;
    }
    final repo = ref.read(conversationRepositoryProvider);
    final created = await repo.createConversation(title: title);
    ref.invalidateSelf();
    return created.id;
  }

  Future<void> refreshList() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      if (PrototypeConfig.isEnabled) {
        await Future<void>.delayed(const Duration(milliseconds: 400));
        return ConversationFixtures.cachedConversations()
            .where((c) => !c.isArchived)
            .toList();
      }
      final repo = ref.read(conversationRepositoryProvider);
      final items = await repo.syncConversations();
      return items.where((c) => !c.isArchived).toList();
    });
  }
}

class ConversationDetailState {
  const ConversationDetailState({
    required this.conversation,
    required this.messages,
    this.streamingText,
    this.isStreaming = false,
    this.errorMessage,
  });

  final Conversation conversation;
  final List<AgentMessage> messages;
  final String? streamingText;
  final bool isStreaming;
  final String? errorMessage;

  List<AgentMessage> get displayMessages {
    if (streamingText == null || streamingText!.isEmpty) {
      return messages;
    }
    return [
      ...messages,
      AgentMessage(
        id: '_streaming',
        role: 'assistant',
        seq: messages.isEmpty ? 1 : messages.last.seq + 1,
        createdAt: DateTime.now().toUtc(),
        content: [ContentBlock.textBlock(streamingText!)],
      ),
    ];
  }

  ConversationDetailState copyWith({
    Conversation? conversation,
    List<AgentMessage>? messages,
    String? streamingText,
    bool clearStreaming = false,
    bool? isStreaming,
    String? errorMessage,
    bool clearError = false,
  }) {
    return ConversationDetailState(
      conversation: conversation ?? this.conversation,
      messages: messages ?? this.messages,
      streamingText:
          clearStreaming ? null : (streamingText ?? this.streamingText),
      isStreaming: isStreaming ?? this.isStreaming,
      errorMessage:
          clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

@riverpod
class ConversationDetail extends _$ConversationDetail {
  @override
  Future<ConversationDetailState> build(String conversationId) async {
    if (PrototypeConfig.isEnabled) {
      await Future<void>.delayed(const Duration(milliseconds: 250));
      final loaded = ConversationFixtures.detailFor(conversationId);
      return ConversationDetailState(
        conversation: loaded.conversation,
        messages: loaded.messages,
      );
    }
    final repo = ref.watch(conversationRepositoryProvider);
    final loaded = await repo.loadConversation(conversationId);
    return ConversationDetailState(
      conversation: loaded.conversation,
      messages: loaded.messages,
    );
  }

  Future<void> reload() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      if (PrototypeConfig.isEnabled) {
        final loaded = ConversationFixtures.detailFor(conversationId);
        return ConversationDetailState(
          conversation: loaded.conversation,
          messages: loaded.messages,
        );
      }
      final repo = ref.read(conversationRepositoryProvider);
      final loaded =
          await repo.loadConversation(conversationId);
      return ConversationDetailState(
        conversation: loaded.conversation,
        messages: loaded.messages,
      );
    });
  }

  Future<void> sendMessage(String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    final current = state.valueOrNull;
    if (current == null) return;

    if (PrototypeConfig.isEnabled) {
      await _prototypeSendMessage(trimmed, current);
      return;
    }

    final repo = ref.read(conversationRepositoryProvider);
    final sse = ref.read(sseConsumerProvider);

    final userId = Ulid().toString();
    final userMessage = AgentMessage(
      id: userId,
      role: 'user',
      seq: current.messages.isEmpty
          ? 1
          : current.messages.map((m) => m.seq).reduce((a, b) => a > b ? a : b) +
              1,
      createdAt: DateTime.now().toUtc(),
      content: [ContentBlock.textBlock(trimmed)],
    );

    await repo.persistUserMessage(
      conversationId: conversationId,
      messageId: userId,
      seq: userMessage.seq,
      text: trimmed,
    );

    state = AsyncValue.data(
      current.copyWith(
        messages: [...current.messages, userMessage],
        isStreaming: true,
        clearStreaming: true,
        clearError: true,
      ),
    );

    try {
      final run = await repo.startRun(
        conversationId: conversationId,
        userText: trimmed,
      );

      final buffer = StringBuffer();
      final done = Completer<void>();
      late final StreamSubscription<AgentEvent> sub;
      sub = sse.events.listen((event) async {
        if (event.type == 'v1.message.delta') {
          final delta = event.deltaText;
          if (delta != null) {
            buffer.write(delta);
            final snap = state.valueOrNull;
            if (snap != null) {
              state = AsyncValue.data(
                snap.copyWith(streamingText: buffer.toString()),
              );
            }
          }
        } else if (event.type == 'v1.run.error') {
          final snap = state.valueOrNull;
          if (snap != null) {
            state = AsyncValue.data(
              snap.copyWith(
                isStreaming: false,
                clearStreaming: true,
                errorMessage: event.errorMessage ?? 'Run failed',
              ),
            );
          }
          if (!done.isCompleted) done.complete();
        } else if (event.type == 'v1.run.completed') {
          await _finalizeAssistant(buffer.toString());
          if (!done.isCompleted) done.complete();
        }
      });

      await sse.connect(run.runId);
      await done.future.timeout(
        const Duration(minutes: 5),
        onTimeout: () async {
          await _finalizeAssistant(buffer.toString());
        },
      );
      await sub.cancel();
    } on XfApiException catch (e) {
      final snap = state.valueOrNull;
      if (snap != null) {
        state = AsyncValue.data(
          snap.copyWith(
            isStreaming: false,
            clearStreaming: true,
            errorMessage: _userMessage(e),
          ),
        );
      }
    }
  }

  Future<void> _prototypeSendMessage(
    String trimmed,
    ConversationDetailState current,
  ) async {
    final userId = Ulid().toString();
    final userSeq = current.messages.isEmpty
        ? 1
        : current.messages.map((m) => m.seq).reduce((a, b) => a > b ? a : b) + 1;
    final userMessage = AgentMessage(
      id: userId,
      role: 'user',
      seq: userSeq,
      createdAt: DateTime.now().toUtc(),
      content: [ContentBlock.textBlock(trimmed)],
    );

    PrototypeStore.appendMessage(conversationId, userMessage);

    state = AsyncValue.data(
      current.copyWith(
        messages: [...current.messages, userMessage],
        isStreaming: true,
        clearStreaming: true,
        clearError: true,
      ),
    );

    final fullReply = ConversationFixtures.simulatedAssistantReply(trimmed);
    final buffer = StringBuffer();
    for (final chunk in ConversationFixtures.streamingChunks(fullReply)) {
      await Future<void>.delayed(const Duration(milliseconds: 45));
      buffer.write(chunk);
      final snap = state.valueOrNull;
      if (snap != null) {
        state = AsyncValue.data(
          snap.copyWith(streamingText: buffer.toString()),
        );
      }
    }

    await _finalizePrototypeAssistant(buffer.toString());
  }

  Future<void> _finalizePrototypeAssistant(String text) async {
    final snap = state.valueOrNull;
    if (snap == null) return;

    final assistantId = Ulid().toString();
    final seq = snap.messages.isEmpty
        ? 1
        : snap.messages.map((m) => m.seq).reduce((a, b) => a > b ? a : b) + 1;

    final assistant = AgentMessage(
      id: assistantId,
      role: 'assistant',
      seq: seq,
      createdAt: DateTime.now().toUtc(),
      content: [ContentBlock.textBlock(text)],
    );

    if (text.isNotEmpty) {
      PrototypeStore.appendMessage(conversationId, assistant);
    }

    state = AsyncValue.data(
      snap.copyWith(
        messages: text.isEmpty ? snap.messages : [...snap.messages, assistant],
        isStreaming: false,
        clearStreaming: true,
      ),
    );
  }

  Future<void> _finalizeAssistant(String text) async {
    final snap = state.valueOrNull;
    if (snap == null) return;

    final repo = ref.read(conversationRepositoryProvider);
    final assistantId = Ulid().toString();
    final seq = snap.messages.isEmpty
        ? 1
        : snap.messages.map((m) => m.seq).reduce((a, b) => a > b ? a : b) + 1;

    if (text.isNotEmpty) {
      await repo.persistAssistantMessage(
        conversationId: conversationId,
        messageId: assistantId,
        seq: seq,
        text: text,
      );
    }

    final assistant = AgentMessage(
      id: assistantId,
      role: 'assistant',
      seq: seq,
      createdAt: DateTime.now().toUtc(),
      content: [ContentBlock.textBlock(text)],
    );

    state = AsyncValue.data(
      snap.copyWith(
        messages: text.isEmpty ? snap.messages : [...snap.messages, assistant],
        isStreaming: false,
        clearStreaming: true,
      ),
    );
  }

  String _userMessage(XfApiException e) {
    return e.when(
      unauthorized: (message) => message ?? 'Session expired',
      forbidden: (message) => message ?? 'Forbidden',
      notFound: (message) => message ?? 'Not found',
      conflict: (message) => message ?? 'Conflict',
      validation: (message, _) => message ?? 'Validation failed',
      network: (message) => message ?? 'Network error',
      server: (_, message) => message ?? 'Server error',
      unknown: (message) => message ?? 'Something went wrong',
    );
  }
}
