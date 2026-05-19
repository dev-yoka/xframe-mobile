import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:xframe_mobile/api/xf_api_exception.dart';
import 'package:xframe_mobile/config/prototype_config.dart';
import 'package:xframe_mobile/db/drift_database.dart';
import 'package:xframe_mobile/features/conversations/providers/conversation_providers.dart';
import 'package:xframe_mobile/prototype/fixtures/conversation_fixtures.dart';
import 'package:xframe_mobile/ui/components/xf_conversation_cell.dart';
import 'package:xframe_mobile/ui/components/xf_states.dart';
import 'package:xframe_mobile/ui/tokens.dart';

/// Conversation list with pull-to-refresh and local cache fallback.
class ConversationsListScreen extends ConsumerStatefulWidget {
  const ConversationsListScreen({super.key});

  @override
  ConsumerState<ConversationsListScreen> createState() =>
      _ConversationsListScreenState();
}

class _ConversationsListScreenState
    extends ConsumerState<ConversationsListScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final asyncList = ref.watch(conversationsListProvider);
    final useRichCells = PrototypeConfig.isEnabled;

    return CupertinoPageScaffold(
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          CupertinoSliverNavigationBar(
            largeTitle: Text(useRichCells ? 'Agent' : 'Conversations'),
            trailing: CupertinoButton(
              padding: EdgeInsets.zero,
              onPressed: () => _createConversation(context, ref),
              child: const Icon(CupertinoIcons.plus),
            ),
          ),
          if (useRichCells)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  XfTokens.space4,
                  0,
                  XfTokens.space4,
                  XfTokens.space2,
                ),
                child: CupertinoSearchTextField(
                  placeholder: 'Search conversations',
                  onChanged: (value) => setState(() => _query = value.trim()),
                ),
              ),
            ),
          CupertinoSliverRefreshControl(
            onRefresh: () =>
                ref.read(conversationsListProvider.notifier).refreshList(),
          ),
          asyncList.when(
            loading: () => const SliverFillRemaining(
              child: XfLoadingIndicator(label: 'Loading conversations…'),
            ),
            error: (error, _) => SliverFillRemaining(
              child: XfErrorView(
                message: _errorMessage(error),
                onRetry: () =>
                    ref.read(conversationsListProvider.notifier).refreshList(),
              ),
            ),
            data: (items) {
              final visible = _filter(items);
              if (visible.isEmpty) {
                return const SliverFillRemaining(
                  child: XfEmptyState(
                    title: 'No conversations yet',
                    description:
                        'Start a new chat to work with the pricing agent.',
                    icon: CupertinoIcons.chat_bubble_2,
                  ),
                );
              }
              return SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final row = visible[index];
                    final title = row.title?.trim().isNotEmpty == true
                        ? row.title!
                        : 'Untitled';
                    if (useRichCells) {
                      return XfConversationCell(
                        title: title,
                        preview: ConversationFixtures.previewFor(row.id),
                        updatedAt: row.updatedAt,
                        isPinned: row.isPinned,
                        unreadCount: row.id ==
                                ConversationFixtures.convApproval
                            ? 1
                            : 0,
                        onTap: () => context.push('/conversations/${row.id}'),
                      );
                    }
                    return XfConversationCell(
                      title: title,
                      preview: _formatUpdatedAt(row.updatedAt),
                      updatedAt: row.updatedAt,
                      isPinned: row.isPinned,
                      onTap: () => context.push('/conversations/${row.id}'),
                    );
                  },
                  childCount: visible.length,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  List<CachedConversation> _filter(List<CachedConversation> items) {
    var visible = items.where((c) => !c.isArchived).toList();
    if (_query.isEmpty) return visible;
    final q = _query.toLowerCase();
    return visible.where((c) {
      final title = (c.title ?? '').toLowerCase();
      final preview =
          ConversationFixtures.previewFor(c.id).toLowerCase();
      return title.contains(q) || preview.contains(q);
    }).toList();
  }

  Future<void> _createConversation(BuildContext context, WidgetRef ref) async {
    try {
      final id = await ref
          .read(conversationsListProvider.notifier)
          .createConversation();
      if (context.mounted) {
        await context.push('/conversations/$id');
      }
    } on XfApiException catch (e) {
      if (!context.mounted) return;
      await showCupertinoDialog<void>(
        context: context,
        builder: (context) => CupertinoAlertDialog(
          title: const Text('Could not create chat'),
          content: Text(_errorMessage(e)),
          actions: [
            CupertinoDialogAction(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  String _formatUpdatedAt(DateTime updatedAt) {
    final local = updatedAt.toLocal();
    final hour = local.hour % 12 == 0 ? 12 : local.hour % 12;
    final period = local.hour >= 12 ? 'PM' : 'AM';
    final minute = local.minute.toString().padLeft(2, '0');
    return '${local.month}/${local.day}/${local.year} '
        '$hour:$minute $period';
  }

  String _errorMessage(Object error) {
    if (error is XfApiException) {
      return error.when(
        unauthorized: (m) => m ?? 'Session expired',
        forbidden: (m) => m ?? 'Forbidden',
        notFound: (m) => m ?? 'Not found',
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
