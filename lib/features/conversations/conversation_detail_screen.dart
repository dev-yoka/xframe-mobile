import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:xframe_mobile/api/generated/xframe_agent/models.dart';
import 'package:xframe_mobile/api/xf_api_exception.dart';
import 'package:xframe_mobile/config/prototype_config.dart';
import 'package:xframe_mobile/features/conversations/providers/conversation_providers.dart';
import 'package:xframe_mobile/features/messages/compose_bar.dart';
import 'package:xframe_mobile/features/messages/inline_tool_proposal.dart';
import 'package:xframe_mobile/features/messages/message_bubble.dart';
import 'package:xframe_mobile/prototype/fixtures/conversation_fixtures.dart';
import 'package:xframe_mobile/ui/components/xf_states.dart';
import 'package:xframe_mobile/ui/tokens.dart';

class ConversationDetailScreen extends ConsumerStatefulWidget {
  const ConversationDetailScreen({
    required this.conversationId,
    super.key,
  });

  final String conversationId;

  @override
  ConsumerState<ConversationDetailScreen> createState() =>
      _ConversationDetailScreenState();
}

class _ConversationDetailScreenState
    extends ConsumerState<ConversationDetailScreen> {
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: XfTokens.motionBase,
        curve: XfTokens.motionStandard,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final asyncDetail =
        ref.watch(conversationDetailProvider(widget.conversationId));

    return asyncDetail.when(
      loading: () => const CupertinoPageScaffold(
        child: XfLoadingIndicator(label: 'Loading conversation…'),
      ),
      error: (error, _) => CupertinoPageScaffold(
        navigationBar: const CupertinoNavigationBar(
          middle: Text('Conversation'),
        ),
        child: XfErrorView(
          message: _errorMessage(error),
          onRetry: () => ref
              .read(conversationDetailProvider(widget.conversationId).notifier)
              .reload(),
        ),
      ),
      data: (detail) {
        _scrollToBottom();
        final title = detail.conversation.title?.trim().isNotEmpty == true
            ? detail.conversation.title!
            : 'Conversation';
        final messages = detail.displayMessages;

        return CupertinoPageScaffold(
          navigationBar: CupertinoNavigationBar(
            middle: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: XfTokens.headline,
                ),
                if (detail.isStreaming)
                  Text(
                    'Agent is thinking…',
                    style: XfTokens.caption1.copyWith(
                      color: XfTokens.brandPrimary.resolveFrom(context),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
              ],
            ),
          ),
          child: SafeArea(
            top: false,
            child: Column(
              children: [
                if (detail.errorMessage != null)
                  _InlineWarning(message: detail.errorMessage!),
                Expanded(
                  child: _MessageList(
                    controller: _scrollController,
                    messages: messages,
                    conversationId: widget.conversationId,
                  ),
                ),
                if (detail.isStreaming)
                  const _TypingIndicator(),
                ComposeBar(
                  enabled: !detail.isStreaming,
                  onSend: (text) {
                    ref
                        .read(
                          conversationDetailProvider(widget.conversationId)
                              .notifier,
                        )
                        .sendMessage(text);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  String _errorMessage(Object error) {
    if (error is XfApiException) {
      return error.when(
        unauthorized: (m) => m ?? 'Session expired',
        forbidden: (m) => m ?? 'Forbidden',
        notFound: (m) => m ?? 'Conversation not found',
        conflict: (m) => m ?? 'Conflict',
        validation: (m, _) => m ?? 'Validation failed',
        network: (m) => m ?? 'Cannot reach the agent service',
        server: (_, m) => m ?? 'Agent service error',
        unknown: (m) => m ?? 'Something went wrong',
      );
    }
    return error.toString();
  }
}

class _MessageList extends StatelessWidget {
  const _MessageList({
    required this.controller,
    required this.messages,
    required this.conversationId,
  });

  final ScrollController controller;
  final List<AgentMessage> messages;
  final String conversationId;

  bool get _showProposal =>
      PrototypeConfig.isEnabled &&
      conversationId == ConversationFixtures.convApproval;

  @override
  Widget build(BuildContext context) {
    final extra = _showProposal ? 1 : 0;
    return ListView.builder(
      controller: controller,
      padding: const EdgeInsets.fromLTRB(
        XfTokens.space4,
        XfTokens.space3,
        XfTokens.space4,
        XfTokens.space2,
      ),
      itemCount: messages.length + extra,
      itemBuilder: (context, index) {
        if (_showProposal && index == messages.length) {
          return const InlineToolProposal(
            toolName: 'set_fx_spread',
            summary:
                'Adjust MXN→USD spread from 87 → 92 bps for tier-2 partners.',
            quoteId: 'Q-1042',
            corridor: 'MXN → USD',
            spreadBps: 92,
          );
        }
        return MessageBubble(message: messages[index]);
      },
    );
  }
}

class _InlineWarning extends StatelessWidget {
  const _InlineWarning({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final orange = CupertinoColors.systemOrange.resolveFrom(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: XfTokens.space4,
        vertical: XfTokens.space3,
      ),
      decoration: BoxDecoration(
        color: orange.withOpacity(0.12),
        border: Border(
          bottom: BorderSide(
            color: orange.withOpacity(0.3),
            width: XfTokens.hairline,
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(CupertinoIcons.exclamationmark_triangle_fill,
              size: 16, color: orange),
          const SizedBox(width: XfTokens.space2),
          Expanded(
            child: Text(
              message,
              style: XfTokens.footnote.copyWith(
                color: CupertinoColors.label.resolveFrom(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TypingIndicator extends StatefulWidget {
  const _TypingIndicator();

  @override
  State<_TypingIndicator> createState() => _TypingIndicatorState();
}

class _TypingIndicatorState extends State<_TypingIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final fill = CupertinoColors.secondarySystemBackground.resolveFrom(context);
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          XfTokens.space4,
          0,
          XfTokens.space4,
          XfTokens.space2,
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: XfTokens.space3 + 2,
            vertical: XfTokens.space3,
          ),
          decoration: BoxDecoration(
            color: fill,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(XfTokens.radiusLg + 2),
              topRight: Radius.circular(XfTokens.radiusLg + 2),
              bottomLeft: Radius.circular(XfTokens.radiusXs),
              bottomRight: Radius.circular(XfTokens.radiusLg + 2),
            ),
            border: Border.all(
              color: CupertinoColors.separator.resolveFrom(context),
              width: XfTokens.hairline,
            ),
          ),
          child: AnimatedBuilder(
            animation: _ctrl,
            builder: (context, _) {
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(3, (i) {
                  final phase = (_ctrl.value + i * 0.18) % 1.0;
                  final t = (phase < 0.5 ? phase * 2 : (1 - phase) * 2);
                  return Padding(
                    padding: EdgeInsets.only(right: i == 2 ? 0 : 5),
                    child: Opacity(
                      opacity: 0.4 + 0.6 * t,
                      child: Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: XfTokens.brandPrimary.resolveFrom(context),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  );
                }),
              );
            },
          ),
        ),
      ),
    );
  }
}
