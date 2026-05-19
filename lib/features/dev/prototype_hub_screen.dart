import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:xframe_mobile/config/prototype_config.dart';
import 'package:xframe_mobile/features/conversations/providers/conversation_providers.dart';
import 'package:xframe_mobile/features/tools/tool_approval_sheet.dart';
import 'package:xframe_mobile/prototype/fixtures/conversation_fixtures.dart';
import 'package:xframe_mobile/ui/tokens.dart';

/// Debug hub for previewing screens and flows in prototype mode.
class PrototypeHubScreen extends ConsumerWidget {
  const PrototypeHubScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return CupertinoPageScaffold(
      child: CustomScrollView(
        slivers: [
          const CupertinoSliverNavigationBar(
            largeTitle: Text('More'),
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              _SectionHeader(title: 'Screens'),
              _HubTile(
                icon: CupertinoIcons.chat_bubble_2,
                title: 'New conversation',
                subtitle: 'Empty thread',
                onTap: () async {
                  final id = await ref
                      .read(conversationsListProvider.notifier)
                      .createConversation(title: 'Prototype chat');
                  if (context.mounted) {
                    await context.push('/conversations/$id');
                  }
                },
              ),
              _HubTile(
                icon: CupertinoIcons.text_bubble,
                title: 'Pricing review thread',
                subtitle: 'Rich assistant markdown',
                onTap: () => context.push(
                  '/conversations/${ConversationFixtures.convPricingReview}',
                ),
              ),
              _HubTile(
                icon: CupertinoIcons.checkmark_shield,
                title: 'Tool approval sheet',
                subtitle: 'Phase 7 modal',
                onTap: () => showToolApprovalSheet(
                  context,
                  quoteId: 'Q-1042',
                  corridor: 'MXN → USD',
                  spreadBps: 92,
                ),
              ),
              const _SectionHeader(title: 'About'),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: XfTokens.space4,
                  vertical: XfTokens.space2,
                ),
                child: Text(
                  PrototypeConfig.isEnabled
                      ? 'PROTOTYPE_MODE is on. Live APIs are not called for conversations.'
                      : 'Enable with --dart-define=PROTOTYPE_MODE=true',
                  style: XfTokens.footnote.copyWith(
                    color: CupertinoColors.secondaryLabel.resolveFrom(context),
                  ),
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        XfTokens.space4,
        XfTokens.space4,
        XfTokens.space4,
        XfTokens.space2,
      ),
      child: Text(
        title.toUpperCase(),
        style: XfTokens.caption1.copyWith(
          color: CupertinoColors.secondaryLabel.resolveFrom(context),
          fontWeight: FontWeight.w600,
          letterSpacing: 0.6,
        ),
      ),
    );
  }
}

class _HubTile extends StatelessWidget {
  const _HubTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: const EdgeInsets.symmetric(
        horizontal: XfTokens.space4,
        vertical: XfTokens.space3,
      ),
      onPressed: onTap,
      child: Row(
        children: [
          Icon(
            icon,
            color: XfTokens.brandPrimary.resolveFrom(context),
          ),
          const SizedBox(width: XfTokens.space3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: XfTokens.headline.copyWith(
                    color: CupertinoColors.label.resolveFrom(context),
                  ),
                ),
                Text(
                  subtitle,
                  style: XfTokens.subhead.copyWith(
                    color: CupertinoColors.secondaryLabel.resolveFrom(context),
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            CupertinoIcons.chevron_forward,
            size: 16,
            color: CupertinoColors.tertiaryLabel,
          ),
        ],
      ),
    );
  }
}
