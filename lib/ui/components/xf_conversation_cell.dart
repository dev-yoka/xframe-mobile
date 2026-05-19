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
    final initials = _initials(title);

    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: XfTokens.space4,
          vertical: XfTokens.space3,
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
            _Avatar(initials: initials),
            const SizedBox(width: XfTokens.space3),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      if (isPinned) ...[
                        Icon(
                          CupertinoIcons.pin_fill,
                          size: 12,
                          color: XfTokens.brandPrimary.resolveFrom(context),
                        ),
                        const SizedBox(width: XfTokens.space1),
                      ],
                      Expanded(
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: XfTokens.headline.copyWith(color: labelColor),
                        ),
                      ),
                      Text(
                        _formatTime(updatedAt),
                        style: XfTokens.caption1.copyWith(color: secondary),
                      ),
                    ],
                  ),
                  const SizedBox(height: XfTokens.space1),
                  Text(
                    preview.isEmpty ? 'No messages yet' : preview,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: XfTokens.subhead.copyWith(color: secondary),
                  ),
                ],
              ),
            ),
            if (unreadCount > 0) ...[
              const SizedBox(width: XfTokens.space2),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 7,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: XfTokens.brandPrimary.resolveFrom(context),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  unreadCount > 9 ? '9+' : '$unreadCount',
                  style: XfTokens.caption2.copyWith(
                    color: CupertinoColors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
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
  const _Avatar({required this.initials});

  final String initials;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            XfTokens.brandPrimary.resolveFrom(context),
            XfTokens.brandPrimary.resolveFrom(context).withValues(alpha: 0.75),
          ],
        ),
        borderRadius: BorderRadius.circular(XfTokens.radiusMd),
      ),
      child: Text(
        initials,
        style: XfTokens.footnote.copyWith(
          color: CupertinoColors.white,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
