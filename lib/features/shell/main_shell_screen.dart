import 'package:flutter/cupertino.dart';
import 'package:xframe_mobile/features/conversations/conversations_list_screen.dart';
import 'package:xframe_mobile/features/dev/prototype_hub_screen.dart';
import 'package:xframe_mobile/features/quotes/quotes_prototype_screen.dart';
import 'package:xframe_mobile/ui/components/xf_prototype_banner.dart';

/// Tab shell for prototype builds: agent chats, quotes, and dev hub.
class MainShellScreen extends StatelessWidget {
  const MainShellScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      tabBar: CupertinoTabBar(
        items: const [
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.chat_bubble_2_fill),
            label: 'Agent',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.doc_text_fill),
            label: 'Quotes',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.square_grid_2x2_fill),
            label: 'More',
          ),
        ],
      ),
      tabBuilder: (context, index) {
        return CupertinoTabView(
          builder: (context) {
            final child = switch (index) {
              0 => const ConversationsListScreen(),
              1 => const QuotesPrototypeScreen(),
              _ => const PrototypeHubScreen(),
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
