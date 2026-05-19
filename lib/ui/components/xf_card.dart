import 'package:flutter/cupertino.dart';
import 'package:xframe_mobile/ui/tokens.dart';

/// A card surface — used for grouped content (pricing summaries,
/// approval status, etc.). Uses `secondarySystemBackground` so it sits
/// above the scaffold in both light and dark mode.
class XfCard extends StatelessWidget {
  const XfCard({
    required this.child,
    this.padding = const EdgeInsets.all(XfTokens.space4),
    super.key,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: CupertinoDynamicColor.resolve(
          CupertinoColors.secondarySystemBackground,
          context,
        ),
        borderRadius: BorderRadius.circular(XfTokens.radiusLg),
      ),
      child: child,
    );
  }
}
