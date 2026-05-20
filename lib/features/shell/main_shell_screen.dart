import 'package:flutter/cupertino.dart';
import 'package:xframe_mobile/features/approvals/approvals_list_screen.dart';
import 'package:xframe_mobile/features/conversations/conversations_list_screen.dart';
import 'package:xframe_mobile/features/profile/profile_screen.dart';
import 'package:xframe_mobile/features/quotes/quotes_prototype_screen.dart';
import 'package:xframe_mobile/prototype/fixtures/approval_fixtures.dart';
import 'package:xframe_mobile/ui/components/xf_prototype_banner.dart';
import 'package:xframe_mobile/ui/tokens.dart';

/// 4-tab shell: Agent · Quotes · Approvals · Profile.
class MainShellScreen extends StatelessWidget {
  const MainShellScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pending = ApprovalFixtures.pending.length;
    return CupertinoTabScaffold(
      tabBar: CupertinoTabBar(
        activeColor: XfTokens.brandPrimary.resolveFrom(context),
        items: [
          const BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.chat_bubble_2),
            activeIcon: Icon(CupertinoIcons.chat_bubble_2_fill),
            label: 'Agent',
          ),
          const BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.doc_text),
            activeIcon: Icon(CupertinoIcons.doc_text_fill),
            label: 'Quotes',
          ),
          BottomNavigationBarItem(
            icon: _TabBadge(
              count: pending,
              child: const Icon(CupertinoIcons.checkmark_shield),
            ),
            activeIcon: _TabBadge(
              count: pending,
              child: const Icon(CupertinoIcons.checkmark_shield_fill),
            ),
            label: 'Approvals',
          ),
          const BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.person_circle),
            activeIcon: Icon(CupertinoIcons.person_circle_fill),
            label: 'Profile',
          ),
        ],
      ),
      tabBuilder: (context, index) {
        return CupertinoTabView(
          builder: (context) {
            final child = switch (index) {
              0 => const ConversationsListScreen(),
              1 => const QuotesPrototypeScreen(),
              2 => const ApprovalsListScreen(),
              _ => const ProfileScreen(),
            };
            return Column(
              children: [
                const XfPrototypeBanner(),
                Expanded(child: child),
              ],
            );
          },
        );
      },
    );
  }
}

class _TabBadge extends StatelessWidget {
  const _TabBadge({required this.count, required this.child});

  final int count;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (count == 0) return child;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        Positioned(
          right: -8,
          top: -4,
          child: Container(
            constraints: const BoxConstraints(minWidth: 16),
            height: 16,
            padding: const EdgeInsets.symmetric(horizontal: 5),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: CupertinoColors.systemRed.resolveFrom(context),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: CupertinoColors.systemBackground.resolveFrom(context),
                width: 1.5,
              ),
            ),
            child: Text(
              count > 9 ? '9+' : '$count',
              style: const TextStyle(
                fontSize: 10,
                color: CupertinoColors.white,
                fontWeight: FontWeight.w700,
                height: 1.0,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
