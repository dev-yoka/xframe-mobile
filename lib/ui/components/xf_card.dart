import 'package:flutter/cupertino.dart';
import 'package:xframe_mobile/ui/tokens.dart';

/// Card surface elevation. Flat is used inside scroll lists; raised lifts
/// off the scaffold with a soft shadow and a hairline border for a crisp
/// edge in both light and dark mode.
enum XfCardElevation { flat, raised }

/// A card surface — used for grouped content (pricing summaries,
/// approval status, etc.). Uses `secondarySystemBackground` so it sits
/// above the scaffold in both light and dark mode.
class XfCard extends StatelessWidget {
  const XfCard({
    required this.child,
    this.padding = const EdgeInsets.all(XfTokens.space4),
    this.elevation = XfCardElevation.flat,
    this.onTap,
    super.key,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final XfCardElevation elevation;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final raised = elevation == XfCardElevation.raised;
    final card = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: CupertinoDynamicColor.resolve(
          CupertinoColors.secondarySystemBackground,
          context,
        ),
        borderRadius: BorderRadius.circular(XfTokens.radiusLg),
        border: raised
            ? Border.all(
                color: CupertinoColors.separator.resolveFrom(context),
                width: XfTokens.hairline,
              )
            : null,
        boxShadow: raised ? XfTokens.shadowMd(context) : null,
      ),
      child: child,
    );

    if (onTap == null) return card;
    return CupertinoButton(
      padding: EdgeInsets.zero,
      borderRadius: BorderRadius.circular(XfTokens.radiusLg),
      onPressed: onTap,
      child: card,
    );
  }
}
