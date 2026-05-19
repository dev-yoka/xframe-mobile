import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:xframe_mobile/ui/tokens.dart';

/// A tappable list row with optional leading/trailing widgets.
/// Heights honor the 44pt minimum tap target.
class XfListTile extends StatelessWidget {
  const XfListTile({
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
    super.key,
  });

  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final row = Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: XfTokens.space4,
        vertical: XfTokens.space3,
      ),
      child: Row(
        children: [
          if (leading != null) ...[
            leading!,
            const SizedBox(width: XfTokens.space3),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: XfTokens.body),
                if (subtitle != null) ...[
                  const SizedBox(height: XfTokens.space1),
                  Text(
                    subtitle!,
                    style: XfTokens.footnote.copyWith(
                      color: CupertinoDynamicColor.resolve(
                        CupertinoColors.secondaryLabel,
                        context,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (trailing != null) ...[
            const SizedBox(width: XfTokens.space3),
            trailing!,
          ],
        ],
      ),
    );

    if (onTap == null) return row;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        HapticFeedback.selectionClick();
        onTap!.call();
      },
      child: row,
    );
  }
}
