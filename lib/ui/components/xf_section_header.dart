import 'package:flutter/cupertino.dart';
import 'package:xframe_mobile/ui/tokens.dart';

/// Eyebrow-style section header used inside scroll lists.
class XfSectionHeader extends StatelessWidget {
  const XfSectionHeader({
    required this.title,
    this.trailing,
    this.padding = const EdgeInsets.fromLTRB(
      XfTokens.space4,
      XfTokens.space5,
      XfTokens.space4,
      XfTokens.space2,
    ),
    super.key,
  });

  final String title;
  final Widget? trailing;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final secondary = CupertinoColors.secondaryLabel.resolveFrom(context);
    return Padding(
      padding: padding,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Text(
              title.toUpperCase(),
              style: XfTokens.eyebrow.copyWith(color: secondary),
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}
