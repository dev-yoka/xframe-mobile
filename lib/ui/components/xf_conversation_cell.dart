import 'package:flutter/cupertino.dart';
import 'package:xframe_mobile/ui/tokens.dart';

/// Rich list row for conversation inbox (avatar, preview, time, pin).
class XfConversationCell extends StatelessWidget {
  const XfConversationCell({
    required this.title,
    required this.preview,
    required this.updatedAt,
    required this.onTap,
    this.isPinned = false,
    this.unreadCount = 0,
    super.key,
  });

  final String title;
  final String preview;
  final DateTime updatedAt;
  final VoidCallback onTap;
  final bool isPinned;
  final int unreadCount;

  @override
  Widget build(BuildContext context) {
    final labelColor = CupertinoColors.label.resolveFrom(context);
    final secondary = CupertinoColors.secondaryLabel.resolveFrom(context);
    final brand = XfTokens.brandPrimary.resolveFrom(context);
    final initials = _initials(title);
    final hasUnread = unreadCount > 0;
    final gradient = _gradientForTitle(title);

    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: XfTokens.space4,
          vertical: XfTokens.space3 + 2,
        ),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: CupertinoColors.separator.resolveFrom(context),
              width: XfTokens.hairline,
            ),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Avatar(
              initials: initials,
              gradient: gradient,
              hasUnread: hasUnread,
            ),
            const SizedBox(width: XfTokens.space3 + 2),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      if (isPinned) ...[
                        Icon(
                          CupertinoIcons.pin_fill,
                          size: 11,
                          color: brand,
                        ),
                        const SizedBox(width: XfTokens.space1 + 2),
                      ],
                      Expanded(
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: XfTokens.headline.copyWith(
                            color: labelColor,
                            fontWeight: hasUnread
                                ? FontWeight.w700
                                : FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: XfTokens.space2),
                      Text(
                        _formatTime(updatedAt),
                        style: XfTokens.caption1.copyWith(
                          color: hasUnread ? brand : secondary,
                          fontWeight: hasUnread
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: XfTokens.space1 + 1),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          preview.isEmpty ? 'No messages yet' : preview,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: XfTokens.subhead.copyWith(
                            color: hasUnread ? labelColor : secondary,
                          ),
                        ),
                      ),
                      if (hasUnread) ...[
                        const SizedBox(width: XfTokens.space2),
                        Container(
                          margin: const EdgeInsets.only(top: 2),
                          constraints: const BoxConstraints(minWidth: 20),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            gradient: XfTokens.brandGradient(context),
                            borderRadius:
                                BorderRadius.circular(XfTokens.radiusFull),
                            boxShadow: XfTokens.brandGlow(context),
                          ),
                          child: Text(
                            unreadCount > 9 ? '9+' : '$unreadCount',
                            textAlign: TextAlign.center,
                            style: XfTokens.caption2.copyWith(
                              color: CupertinoColors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static String _initials(String title) {
    final parts = title.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty) return '?';
    if (parts.length == 1) {
      final word = parts.first;
      return word.length >= 2
          ? word.substring(0, 2).toUpperCase()
          : word[0].toUpperCase();
    }
    return '${parts.first[0]}${parts[1][0]}'.toUpperCase();
  }

  static List<Color> _gradientForTitle(String title) {
    if (title.isEmpty) return XfTokens.avatarGradients.first;
    final hash = title.codeUnits.fold<int>(0, (a, b) => a + b);
    return XfTokens.avatarGradients[hash % XfTokens.avatarGradients.length];
  }

  static String _formatTime(DateTime updatedAt) {
    final local = updatedAt.toLocal();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(local.year, local.month, local.day);
    if (day == today) {
      final hour = local.hour % 12 == 0 ? 12 : local.hour % 12;
      final period = local.hour >= 12 ? 'PM' : 'AM';
      final minute = local.minute.toString().padLeft(2, '0');
      return '$hour:$minute $period';
    }
    if (day == today.subtract(const Duration(days: 1))) {
      return 'Yesterday';
    }
    return '${local.month}/${local.day}';
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({
    required this.initials,
    required this.gradient,
    required this.hasUnread,
  });

  final String initials;
  final List<Color> gradient;
  final bool hasUnread;

  @override
  Widget build(BuildContext context) {
    final tile = Container(
      width: 48,
      height: 48,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: gradient,
        ),
        borderRadius: BorderRadius.circular(XfTokens.radiusMd + 2),
        boxShadow: [
          BoxShadow(
            color: gradient.last.withOpacity(0.32),
            offset: const Offset(0, 4),
            blurRadius: 10,
            spreadRadius: -2,
          ),
        ],
      ),
      child: Text(
        initials,
        style: XfTokens.subhead.copyWith(
          color: CupertinoColors.white,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.2,
        ),
      ),
    );

    if (!hasUnread) return tile;

    final scaffold =
        CupertinoColors.systemBackground.resolveFrom(context);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        tile,
        Positioned(
          right: -2,
          top: -2,
          child: Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: XfTokens.brandPrimary.resolveFrom(context),
              shape: BoxShape.circle,
              border: Border.all(color: scaffold, width: 2),
            ),
          ),
        ),
      ],
    );
  }
}
