import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:xframe_mobile/api/xf_api_exception.dart';
import 'package:xframe_mobile/features/conversations/providers/conversation_providers.dart';
import 'package:xframe_mobile/features/messages/compose_bar.dart';
import 'package:xframe_mobile/features/messages/message_bubble.dart';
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
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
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
            middle: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          child: SafeArea(
            top: false,
            child: Column(
              children: [
                if (detail.errorMessage != null)
                  Container(
                    width: double.infinity,
                    color: CupertinoColors.systemOrange
                        .resolveFrom(context)
                        .withValues(alpha: 0.15),
                    padding: const EdgeInsets.all(XfTokens.space3),
                    child: Text(
                      detail.errorMessage!,
                      style: XfTokens.footnote,
                    ),
                  ),
                Expanded(
                  child: ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.symmetric(
                      horizontal: XfTokens.space4,
                      vertical: XfTokens.space2,
                    ),
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      return MessageBubble(message: messages[index]);
                    },
                  ),
                ),
                if (detail.isStreaming)
                  const Padding(
                    padding: EdgeInsets.only(bottom: XfTokens.space1),
                    child: CupertinoActivityIndicator(radius: 10),
                  ),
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
