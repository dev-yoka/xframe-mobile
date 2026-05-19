import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:xframe_mobile/ui/tokens.dart';

/// Button variants — semantics, not just color.
enum XfButtonVariant { primary, secondary, destructive }

/// xFRAME button. Cupertino styling, haptics on tap, accessible 44pt minimum.
class XfButton extends StatelessWidget {
  const XfButton({
    required this.label,
    required this.onPressed,
    this.variant = XfButtonVariant.primary,
    this.fullWidth = false,
    this.loading = false,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final XfButtonVariant variant;
  final bool fullWidth;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final disabled = onPressed == null || loading;

    final bgColor = switch (variant) {
      XfButtonVariant.primary => XfTokens.brandPrimary,
      XfButtonVariant.secondary => CupertinoColors.secondarySystemFill,
      XfButtonVariant.destructive => CupertinoColors.systemRed,
    };

    final fgColor = switch (variant) {
      XfButtonVariant.primary => CupertinoColors.white,
      XfButtonVariant.secondary => CupertinoColors.label,
      XfButtonVariant.destructive => CupertinoColors.white,
    };

    final resolvedBg = CupertinoDynamicColor.resolve(bgColor, context);
    final resolvedFg = CupertinoDynamicColor.resolve(fgColor, context);

    final button = CupertinoButton(
      padding: const EdgeInsets.symmetric(
        horizontal: XfTokens.space5,
        vertical: XfTokens.space3,
      ),
      borderRadius: BorderRadius.circular(XfTokens.radiusMd),
      color: disabled ? resolvedBg.withOpacity(0.4) : resolvedBg,
      onPressed: disabled
          ? null
          : () {
              HapticFeedback.selectionClick();
              onPressed!.call();
            },
      child: loading
          ? CupertinoActivityIndicator(color: resolvedFg)
          : Text(
              label,
              style: XfTokens.headline.copyWith(color: resolvedFg),
            ),
    );

    if (fullWidth) {
      return SizedBox(width: double.infinity, child: button);
    }
    return button;
  }
}
