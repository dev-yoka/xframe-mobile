import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:xframe_mobile/features/flows/pricing_request_flow_screen.dart';
import 'package:xframe_mobile/prototype/fixtures/approval_fixtures.dart';
import 'package:xframe_mobile/prototype/fixtures/conversation_fixtures.dart';
import 'package:xframe_mobile/ui/components/xf_grid_background.dart';
import 'package:xframe_mobile/ui/components/xf_section_header.dart';
import 'package:xframe_mobile/ui/components/xf_wordmark.dart';
import 'package:xframe_mobile/ui/tokens.dart';

/// "Hi Alex — what would you like to do?" home: a 2×3 grid of starter tiles
/// + a recent-threads strip. Tapping a tile launches a guided flow.
class AgentHomeScreen extends ConsumerWidget {
  const AgentHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pending = ApprovalFixtures.pending.length;

    return CupertinoPageScaffold(
      child: XfGridBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              const _TopBar(),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    const _Greeting(),
                    const SizedBox(height: XfTokens.space5),
                    _TileGrid(pending: pending),
                    const SizedBox(height: XfTokens.space6),
                    const XfSectionHeader(title: 'Recent threads'),
                    _RecentThreads(),
                    const SizedBox(height: XfTokens.space8),
                  ],
                ),
              ),
              _ComposeStub(),
            ],
          ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    final brand = XfTokens.brandPrimary.resolveFrom(context);
    final structural = XfTokens.structural.resolveFrom(context);
    final secondary = XfTokens.secondaryGrey.resolveFrom(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        XfTokens.space4,
        XfTokens.space2,
        XfTokens.space4,
        XfTokens.space2,
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: XfTokens.surfaceMuted.resolveFrom(context),
              borderRadius: BorderRadius.circular(XfTokens.radiusSm),
              border: Border.all(
                color: XfTokens.hairlineColor.resolveFrom(context),
                width: XfTokens.border,
              ),
            ),
            child: const XfWordmark.small(),
          ),
          const SizedBox(width: XfTokens.space3),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'xFRAME Agent',
                    style: XfTokens.headline.copyWith(color: structural),
                  ),
                  const SizedBox(width: XfTokens.space2),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: brand,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
              Text(
                'Online',
                style: XfTokens.caption1.copyWith(color: secondary),
              ),
            ],
          ),
          const Spacer(),
          _IconAction(
            icon: CupertinoIcons.clock,
            onPressed: () => _showHistory(context),
          ),
          const SizedBox(width: XfTokens.space2),
          _IconAction(
            icon: CupertinoIcons.square_pencil,
            onPressed: () => _newChat(context),
          ),
        ],
      ),
    );
  }

  void _showHistory(BuildContext context) {
    showCupertinoModalPopup<void>(
      context: context,
      builder: (ctx) => CupertinoActionSheet(
        title: const Text('Recent threads'),
        message: const Text('Tap a thread to continue, or start a new one.'),
        actions: [
          for (final c in ConversationFixtures.cachedConversations().take(5))
            CupertinoActionSheetAction(
              onPressed: () {
                Navigator.of(ctx).pop();
                context.push('/conversations/${c.id}');
              },
              child: Text(c.title ?? 'Untitled'),
            ),
        ],
        cancelButton: CupertinoActionSheetAction(
          isDefaultAction: true,
          onPressed: () => Navigator.of(ctx).pop(),
          child: const Text('Cancel'),
        ),
      ),
    );
  }

  void _newChat(BuildContext context) {
    Navigator.of(context).push(
      CupertinoPageRoute<void>(
        builder: (_) => const PricingRequestFlowScreen(),
      ),
    );
  }
}

class _IconAction extends StatelessWidget {
  const _IconAction({required this.icon, required this.onPressed});

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onPressed,
      child: Container(
        width: 36,
        height: 36,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: XfTokens.surfaceMuted.resolveFrom(context),
          borderRadius: BorderRadius.circular(XfTokens.radiusSm),
          border: Border.all(
            color: XfTokens.hairlineColor.resolveFrom(context),
            width: XfTokens.border,
          ),
        ),
        child: Icon(
          icon,
          size: 18,
          color: XfTokens.structural.resolveFrom(context),
        ),
      ),
    );
  }
}

class _Greeting extends StatelessWidget {
  const _Greeting();

  @override
  Widget build(BuildContext context) {
    final brand = XfTokens.brandPrimary.resolveFrom(context);
    final structural = XfTokens.structural.resolveFrom(context);
    final secondary = XfTokens.secondaryGrey.resolveFrom(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        XfTokens.space5,
        XfTokens.space5,
        XfTokens.space5,
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Hi Alex',
                style: XfTokens.largeTitle.copyWith(color: structural),
              ),
              const SizedBox(width: XfTokens.space2),
              Container(width: 18, height: 3, color: secondary),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            'what would you like to do?',
            style: XfTokens.largeTitle.copyWith(color: brand),
          ),
        ],
      ),
    );
  }
}

class _TileGrid extends StatelessWidget {
  const _TileGrid({required this.pending});

  final int pending;

  @override
  Widget build(BuildContext context) {
    final tiles = <_Tile>[
      _Tile(
        title: 'Create pricing request',
        icon: CupertinoIcons.sparkles,
        accent: true,
        onTap: () => Navigator.of(context).push(
          CupertinoPageRoute<void>(
            builder: (_) => const PricingRequestFlowScreen(),
          ),
        ),
      ),
      _Tile(
        title: 'Review approvals',
        icon: CupertinoIcons.shield_lefthalf_fill,
        badgeCount: pending,
        onTap: () => context.push('/approvals'),
      ),
      _Tile(
        title: 'Check a corridor rate',
        icon: CupertinoIcons.arrow_2_circlepath,
        onTap: () => _comingSoon(context, 'Corridor lookup'),
      ),
      _Tile(
        title: 'Open a quote',
        icon: CupertinoIcons.doc_text,
        onTap: () => context.push('/quotes/Q-1042'),
      ),
      _Tile(
        title: 'Policy lookup',
        icon: CupertinoIcons.book,
        onTap: () => _comingSoon(context, 'Policy lookup'),
      ),
      _Tile(
        title: 'Summarize my day',
        icon: CupertinoIcons.sparkles,
        onTap: () => _comingSoon(context, 'Daily summary'),
      ),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: XfTokens.space4),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        padding: EdgeInsets.zero,
        itemCount: tiles.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: XfTokens.space3,
          crossAxisSpacing: XfTokens.space3,
          childAspectRatio: 1.05,
        ),
        itemBuilder: (context, i) => tiles[i],
      ),
    );
  }

  void _comingSoon(BuildContext context, String name) {
    showCupertinoDialog<void>(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        title: Text(name),
        content: Padding(
          padding: const EdgeInsets.only(top: XfTokens.space2),
          child: Text('$name is part of a later phase.'),
        ),
        actions: [
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.title,
    required this.icon,
    required this.onTap,
    this.accent = false,
    this.badgeCount = 0,
  });

  final String title;
  final IconData icon;
  final VoidCallback onTap;
  final bool accent;
  final int badgeCount;

  @override
  Widget build(BuildContext context) {
    final brand = XfTokens.brandPrimary.resolveFrom(context);
    final structural = XfTokens.structural.resolveFrom(context);

    final iconBg = accent
        ? brand.withOpacity(0.10)
        : XfTokens.surfaceMuted.resolveFrom(context);
    final iconColor = accent ? brand : structural;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.all(XfTokens.space4),
        decoration: BoxDecoration(
          color: XfTokens.surface.resolveFrom(context),
          borderRadius: BorderRadius.circular(XfTokens.radiusLg),
          border: Border.all(
            color: XfTokens.hairlineColor.resolveFrom(context),
            width: XfTokens.border,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: iconBg,
                    borderRadius: BorderRadius.circular(XfTokens.radiusSm),
                  ),
                  child: Icon(icon, size: 22, color: iconColor),
                ),
                const Spacer(),
                if (badgeCount > 0)
                  Container(
                    constraints: const BoxConstraints(minWidth: 24),
                    height: 24,
                    padding: const EdgeInsets.symmetric(horizontal: 7),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: brand,
                      shape: BoxShape.rectangle,
                      borderRadius:
                          BorderRadius.circular(XfTokens.radiusFull),
                    ),
                    child: Text(
                      '$badgeCount',
                      style: XfTokens.caption2.copyWith(
                        color: CupertinoColors.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
              ],
            ),
            const Spacer(),
            Text(
              title,
              style: XfTokens.headline.copyWith(
                color: structural,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RecentThreads extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final items = ConversationFixtures.cachedConversations().take(3).toList();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: XfTokens.space4),
      child: Column(
        children: [
          for (final f in items)
            _ThreadRow(
              title: f.title ?? 'Untitled',
              timeAgo: '2h ago',
              onTap: () => context.push('/conversations/${f.id}'),
            ),
        ],
      ),
    );
  }
}

class _ThreadRow extends StatelessWidget {
  const _ThreadRow({
    required this.title,
    required this.timeAgo,
    required this.onTap,
  });

  final String title;
  final String timeAgo;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: XfTokens.space2),
        padding: const EdgeInsets.symmetric(
          horizontal: XfTokens.space4,
          vertical: XfTokens.space3,
        ),
        decoration: BoxDecoration(
          color: XfTokens.surface.resolveFrom(context),
          borderRadius: BorderRadius.circular(XfTokens.radiusMd),
          border: Border.all(
            color: XfTokens.hairlineColor.resolveFrom(context),
            width: XfTokens.border,
          ),
        ),
        child: Row(
          children: [
            Icon(
              CupertinoIcons.chat_bubble_text,
              size: 18,
              color: XfTokens.secondaryGrey.resolveFrom(context),
            ),
            const SizedBox(width: XfTokens.space3),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: XfTokens.subhead.copyWith(
                      color: XfTokens.structural.resolveFrom(context),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    timeAgo,
                    style: XfTokens.caption1.copyWith(
                      color: XfTokens.secondaryGrey.resolveFrom(context),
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

class _ComposeStub extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.viewPaddingOf(context).bottom;
    final brand = XfTokens.brandPrimary.resolveFrom(context);

    return Container(
      decoration: BoxDecoration(
        color: XfTokens.surface.resolveFrom(context),
        border: Border(
          top: BorderSide(
            color: XfTokens.hairlineColor.resolveFrom(context),
            width: XfTokens.border,
          ),
        ),
      ),
      padding: EdgeInsets.fromLTRB(
        XfTokens.space2 + 2,
        XfTokens.space2 + 2,
        XfTokens.space2 + 2,
        bottom + XfTokens.space2 + 2,
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: XfTokens.surfaceMuted.resolveFrom(context),
              shape: BoxShape.circle,
              border: Border.all(
                color: XfTokens.hairlineColor.resolveFrom(context),
              ),
            ),
            child: Icon(
              CupertinoIcons.plus,
              size: 18,
              color: XfTokens.secondaryGrey.resolveFrom(context),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => Navigator.of(context).push(
                CupertinoPageRoute<void>(
                  builder: (_) => const PricingRequestFlowScreen(),
                ),
              ),
              child: Container(
                height: 44,
                padding: const EdgeInsets.symmetric(
                  horizontal: XfTokens.space4,
                ),
                alignment: Alignment.centerLeft,
                decoration: BoxDecoration(
                  color: XfTokens.surfaceMuted.resolveFrom(context),
                  borderRadius:
                      BorderRadius.circular(XfTokens.radiusFull),
                  border: Border.all(
                    color: XfTokens.hairlineColor.resolveFrom(context),
                  ),
                ),
                child: Text(
                  'Message xFRAME Agent…',
                  style: XfTokens.body.copyWith(
                    color: XfTokens.secondaryGrey.resolveFrom(context),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: XfTokens.space1 + 2),
          Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: brand,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              CupertinoIcons.mic_fill,
              size: 20,
              color: CupertinoColors.white,
            ),
          ),
        ],
      ),
    );
  }
}
