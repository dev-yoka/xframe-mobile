import 'package:flutter/cupertino.dart';
import 'package:xframe_mobile/prototype/fixtures/profile_fixtures.dart';
import 'package:xframe_mobile/ui/components/xf_states.dart';
import 'package:xframe_mobile/ui/tokens.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  late List<NotificationFixture> _items;

  @override
  void initState() {
    super.initState();
    _items = List.of(ProfileFixtures.notifications);
  }

  void _markAllRead() {
    setState(() {
      _items = _items
          .map((n) => NotificationFixture(
                id: n.id,
                title: n.title,
                body: n.body,
                timeAgo: n.timeAgo,
                icon: n.icon,
                unread: false,
              ))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final unread = _items.where((n) => n.unread).length;

    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: const Text('Notifications'),
        trailing: unread > 0
            ? CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: _markAllRead,
                child: const Text('Mark all read'),
              )
            : null,
      ),
      child: SafeArea(
        bottom: false,
        child: _items.isEmpty
            ? const XfEmptyState(
                title: 'No notifications',
                description: 'You’re all caught up.',
                icon: CupertinoIcons.bell_slash,
              )
            : ListView.separated(
                padding: EdgeInsets.zero,
                itemCount: _items.length,
                separatorBuilder: (_, __) => Padding(
                  padding: const EdgeInsets.only(left: 64),
                  child: Container(
                    height: XfTokens.hairline,
                    color: CupertinoColors.separator.resolveFrom(context),
                  ),
                ),
                itemBuilder: (context, index) =>
                    _NotificationRow(item: _items[index]),
              ),
      ),
    );
  }
}

class _NotificationRow extends StatelessWidget {
  const _NotificationRow({required this.item});

  final NotificationFixture item;

  IconData get _iconData {
    return switch (item.icon) {
      'shield' => CupertinoIcons.shield_lefthalf_fill,
      'sparkles' => CupertinoIcons.sparkles,
      'check' => CupertinoIcons.checkmark_alt_circle_fill,
      'doc' => CupertinoIcons.doc_text_fill,
      'star' => CupertinoIcons.star_fill,
      _ => CupertinoIcons.bell_fill,
    };
  }

  Color _iconTint(BuildContext context) {
    return switch (item.icon) {
      'shield' => CupertinoColors.systemOrange.resolveFrom(context),
      'sparkles' => XfTokens.brandPrimary.resolveFrom(context),
      'check' => CupertinoColors.systemGreen.resolveFrom(context),
      'doc' => CupertinoColors.systemBlue.resolveFrom(context),
      'star' => CupertinoColors.systemYellow.resolveFrom(context),
      _ => XfTokens.brandPrimary.resolveFrom(context),
    };
  }

  @override
  Widget build(BuildContext context) {
    final tint = _iconTint(context);
    return Container(
      color: item.unread
          ? XfTokens.brandPrimary.resolveFrom(context).withOpacity(0.04)
          : null,
      padding: const EdgeInsets.fromLTRB(
        XfTokens.space4,
        XfTokens.space3 + 2,
        XfTokens.space4,
        XfTokens.space3 + 2,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: tint.withOpacity(0.14),
              borderRadius: BorderRadius.circular(XfTokens.radiusMd),
            ),
            child: Icon(_iconData, size: 18, color: tint),
          ),
          const SizedBox(width: XfTokens.space3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    if (item.unread) ...[
                      Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color:
                              XfTokens.brandPrimary.resolveFrom(context),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                    ],
                    Expanded(
                      child: Text(
                        item.title,
                        style: XfTokens.headline.copyWith(
                          color: CupertinoColors.label.resolveFrom(context),
                          fontWeight: item.unread
                              ? FontWeight.w700
                              : FontWeight.w600,
                        ),
                      ),
                    ),
                    Text(
                      item.timeAgo,
                      style: XfTokens.caption1.copyWith(
                        color: CupertinoColors.tertiaryLabel
                            .resolveFrom(context),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  item.body,
                  style: XfTokens.subhead.copyWith(
                    color: CupertinoColors.secondaryLabel.resolveFrom(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
