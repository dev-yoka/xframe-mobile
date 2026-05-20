import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:xframe_mobile/config/prototype_config.dart';
import 'package:xframe_mobile/features/conversations/providers/conversation_providers.dart';
import 'package:xframe_mobile/features/onboarding/onboarding_screen.dart';
import 'package:xframe_mobile/features/tools/tool_approval_sheet.dart';
import 'package:xframe_mobile/prototype/fixtures/conversation_fixtures.dart';
import 'package:xframe_mobile/ui/components/xf_section_header.dart';
import 'package:xframe_mobile/ui/tokens.dart';

/// Developer hub for previewing screens and flows in prototype mode.
class PrototypeHubScreen extends ConsumerWidget {
  const PrototypeHubScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text('Developer')),
      child: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.only(bottom: XfTokens.space8),
          children: [
            const XfSectionHeader(title: 'Onboarding'),
            _Group(children: [
              _Row(
                icon: CupertinoIcons.rocket_fill,
                tint: CupertinoColors.systemPurple,
                title: 'Show onboarding',
                subtitle: '3-page welcome carousel',
                onTap: () => Navigator.of(context).push(
                  CupertinoPageRoute<void>(
                    builder: (ctx) => OnboardingScreen(
                      onDone: () => Navigator.of(ctx).pop(),
                    ),
                  ),
                ),
              ),
            ]),
            const XfSectionHeader(title: 'Conversations'),
            _Group(children: [
              _Row(
                icon: CupertinoIcons.add_circled,
                tint: CupertinoColors.systemBlue,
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
              _Row(
                icon: CupertinoIcons.text_bubble_fill,
                tint: CupertinoColors.systemTeal,
                title: 'Pricing review thread',
                subtitle: 'Rich assistant markdown',
                onTap: () => context.push(
                  '/conversations/${ConversationFixtures.convPricingReview}',
                ),
              ),
              _Row(
                icon: CupertinoIcons.shield_lefthalf_fill,
                tint: CupertinoColors.systemOrange,
                title: 'Approval thread + tool proposal',
                subtitle: 'Inline approval card in chat',
                onTap: () => context.push(
                  '/conversations/${ConversationFixtures.convApproval}',
                ),
              ),
            ]),
            const XfSectionHeader(title: 'Sheets & modals'),
            _Group(children: [
              _Row(
                icon: CupertinoIcons.wand_stars,
                tint: CupertinoColors.systemIndigo,
                title: 'Tool approval — in policy',
                subtitle: 'Spread within 90 bps',
                onTap: () => showToolApprovalSheet(
                  context,
                  quoteId: 'Q-1038',
                  corridor: 'EUR → GBP',
                  spreadBps: 64,
                ),
              ),
              _Row(
                icon: CupertinoIcons.exclamationmark_shield_fill,
                tint: CupertinoColors.systemRed,
                title: 'Tool approval — exception',
                subtitle: 'Over policy max',
                onTap: () => showToolApprovalSheet(
                  context,
                  quoteId: 'Q-1042',
                  corridor: 'MXN → USD',
                  spreadBps: 92,
                ),
              ),
            ]),
            const XfSectionHeader(title: 'Quotes & approvals'),
            _Group(children: [
              _Row(
                icon: CupertinoIcons.doc_text_fill,
                tint: CupertinoColors.systemBlue,
                title: 'Open quote Q-1042',
                subtitle: 'Detail view (over policy)',
                onTap: () => context.push('/quotes/Q-1042'),
              ),
              _Row(
                icon: CupertinoIcons.checkmark_shield_fill,
                tint: CupertinoColors.systemGreen,
                title: 'Open approval A-9001',
                subtitle: 'Pending decision detail',
                onTap: () => context.push('/approvals/A-9001'),
              ),
            ]),
            const XfSectionHeader(title: 'System'),
            _Group(children: [
              _Row(
                icon: CupertinoIcons.bell_circle_fill,
                tint: CupertinoColors.systemRed,
                title: 'Notifications',
                onTap: () => context.push('/notifications'),
              ),
              _Row(
                icon: CupertinoIcons.settings_solid,
                tint: CupertinoColors.systemGrey,
                title: 'Settings',
                onTap: () => context.push('/settings'),
              ),
            ]),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                XfTokens.space4,
                XfTokens.space5,
                XfTokens.space4,
                XfTokens.space2,
              ),
              child: Text(
                PrototypeConfig.isEnabled
                    ? 'PROTOTYPE_MODE is on — all data is mocked, no live APIs.'
                    : 'Enable with --dart-define=PROTOTYPE_MODE=true',
                textAlign: TextAlign.center,
                style: XfTokens.caption1.copyWith(
                  color: CupertinoColors.tertiaryLabel.resolveFrom(context),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Group extends StatelessWidget {
  const _Group({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: XfTokens.space4),
      decoration: BoxDecoration(
        color:
            CupertinoColors.secondarySystemBackground.resolveFrom(context),
        borderRadius: BorderRadius.circular(XfTokens.radiusLg),
        border: Border.all(
          color: CupertinoColors.separator.resolveFrom(context),
          width: XfTokens.hairline,
        ),
      ),
      child: Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            children[i],
            if (i < children.length - 1)
              Padding(
                padding: const EdgeInsets.only(left: 56),
                child: Container(
                  height: XfTokens.hairline,
                  color: CupertinoColors.separator.resolveFrom(context),
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.icon,
    required this.tint,
    required this.title,
    required this.onTap,
    this.subtitle,
  });

  final IconData icon;
  final Color tint;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: XfTokens.space4,
          vertical: XfTokens.space3 - 1,
        ),
        child: Row(
          children: [
            Container(
              width: 28,
              height: 28,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: tint,
                borderRadius: BorderRadius.circular(XfTokens.radiusSm - 1),
              ),
              child: Icon(icon, size: 16, color: CupertinoColors.white),
            ),
            const SizedBox(width: XfTokens.space3),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: XfTokens.body.copyWith(
                      color: CupertinoColors.label.resolveFrom(context),
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: XfTokens.footnote.copyWith(
                        color:
                            CupertinoColors.secondaryLabel.resolveFrom(context),
                      ),
                    ),
                ],
              ),
            ),
            Icon(
              CupertinoIcons.chevron_forward,
              size: 14,
              color: CupertinoColors.tertiaryLabel.resolveFrom(context),
            ),
          ],
        ),
      ),
    );
  }
}
