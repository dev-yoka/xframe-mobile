import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:xframe_mobile/ui/tokens.dart';

/// Button variants — semantics, not just color.
enum XfButtonVariant { primary, secondary, destructive }

/// xFRAME button. Cupertino-native press animation, gradient on primary,
/// haptics on tap, accessible 44pt minimum tap target.
class XfButton extends StatefulWidget {
  const XfButton({
    required this.label,
    required this.onPressed,
    this.variant = XfButtonVariant.primary,
    this.fullWidth = false,
    this.loading = false,
    this.icon,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final XfButtonVariant variant;
  final bool fullWidth;
  final bool loading;
  final IconData? icon;

  @override
  State<XfButton> createState() => _XfButtonState();
}

class _XfButtonState extends State<XfButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final disabled = widget.onPressed == null || widget.loading;

    final fgColor = switch (widget.variant) {
      XfButtonVariant.primary => CupertinoColors.white,
      XfButtonVariant.secondary => CupertinoColors.label.resolveFrom(context),
      XfButtonVariant.destructive => CupertinoColors.white,
    };

    final child = widget.loading
        ? CupertinoActivityIndicator(color: fgColor)
        : Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.icon != null) ...[
                Icon(widget.icon, size: 18, color: fgColor),
                const SizedBox(width: XfTokens.space2),
              ],
              Flexible(
                child: Text(
                  widget.label,
                  style: XfTokens.headline.copyWith(color: fgColor),
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          );

    final decoration = _buildDecoration(context, disabled: disabled);

    final inner = AnimatedContainer(
      duration: XfTokens.motionFast,
      curve: XfTokens.motionStandard,
      constraints: const BoxConstraints(minHeight: 48),
      padding: const EdgeInsets.symmetric(
        horizontal: XfTokens.space5,
        vertical: XfTokens.space3,
      ),
      decoration: decoration,
      alignment: Alignment.center,
      child: child,
    );

    final scaled = AnimatedScale(
      duration: XfTokens.motionFast,
      curve: XfTokens.motionStandard,
      scale: _pressed && !disabled ? 0.97 : 1,
      child: AnimatedOpacity(
        duration: XfTokens.motionFast,
        opacity: disabled ? 0.5 : 1,
        child: inner,
      ),
    );

    final tappable = GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: disabled ? null : (_) => setState(() => _pressed = true),
      onTapCancel: disabled ? null : () => setState(() => _pressed = false),
      onTapUp: disabled ? null : (_) => setState(() => _pressed = false),
      onTap: disabled
          ? null
          : () {
              HapticFeedback.selectionClick();
              widget.onPressed!.call();
            },
      child: scaled,
    );

    if (widget.fullWidth) {
      return SizedBox(width: double.infinity, child: tappable);
    }
    return tappable;
  }

  BoxDecoration _buildDecoration(
    BuildContext context, {
    required bool disabled,
  }) {
    final radius = BorderRadius.circular(XfTokens.radiusMd);
    switch (widget.variant) {
      case XfButtonVariant.primary:
        return BoxDecoration(
          borderRadius: radius,
          gradient: XfTokens.brandGradient(context),
          boxShadow: disabled ? null : XfTokens.brandGlow(context),
        );
      case XfButtonVariant.secondary:
        final fill = CupertinoDynamicColor.resolve(
          CupertinoColors.secondarySystemFill,
          context,
        );
        return BoxDecoration(
          borderRadius: radius,
          color: fill,
          border: Border.all(
            color: CupertinoColors.separator.resolveFrom(context),
            width: XfTokens.hairline,
          ),
        );
      case XfButtonVariant.destructive:
        final base = CupertinoColors.systemRed.resolveFrom(context);
        return BoxDecoration(
          borderRadius: radius,
          color: base,
          boxShadow: disabled
              ? null
              : [
                  BoxShadow(
                    color: base.withOpacity(0.3),
                    offset: const Offset(0, 6),
                    blurRadius: 16,
                    spreadRadius: -4,
                  ),
                ],
        );
    }
  }
}
