import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:xframe_mobile/ui/tokens.dart';

/// Button variants — semantics, not just color.
///
/// In the "Operations Terminal" identity:
/// - `primary`   → solid red (#CC0000) for the dominant Submit / Approve CTA.
/// - `structural`→ solid black, for the workhorse "Continue" button.
/// - `secondary` → white surface with hairline border, for cancel/back.
/// - `destructive` → red border + red label on a white fill, for reject/destroy.
enum XfButtonVariant { primary, structural, secondary, destructive }

/// xFRAME button. Flat fills (no gradients), iOS-native press anim,
/// haptics on tap, accessible 48pt minimum tap target.
class XfButton extends StatefulWidget {
  const XfButton({
    required this.label,
    required this.onPressed,
    this.variant = XfButtonVariant.primary,
    this.fullWidth = false,
    this.loading = false,
    this.icon,
    this.trailingIcon,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final XfButtonVariant variant;
  final bool fullWidth;
  final bool loading;
  final IconData? icon;
  final IconData? trailingIcon;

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
      XfButtonVariant.structural =>
        XfTokens.onStructural.resolveFrom(context),
      XfButtonVariant.secondary => CupertinoColors.label.resolveFrom(context),
      XfButtonVariant.destructive =>
        XfTokens.brandPrimary.resolveFrom(context),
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
                  style: XfTokens.headline.copyWith(
                    color: fgColor,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (widget.trailingIcon != null) ...[
                const SizedBox(width: XfTokens.space2),
                Icon(widget.trailingIcon, size: 18, color: fgColor),
              ],
            ],
          );

    final decoration = _buildDecoration(context, disabled: disabled);

    final inner = AnimatedContainer(
      duration: XfTokens.motionFast,
      curve: XfTokens.motionStandard,
      constraints: const BoxConstraints(minHeight: 52),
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
          color: XfTokens.brandPrimary.resolveFrom(context),
        );
      case XfButtonVariant.structural:
        return BoxDecoration(
          borderRadius: radius,
          color: XfTokens.structural.resolveFrom(context),
        );
      case XfButtonVariant.secondary:
        return BoxDecoration(
          borderRadius: radius,
          color: XfTokens.surface.resolveFrom(context),
          border: Border.all(
            color: XfTokens.hairlineColor.resolveFrom(context),
            width: XfTokens.border,
          ),
        );
      case XfButtonVariant.destructive:
        return BoxDecoration(
          borderRadius: radius,
          color: XfTokens.surface.resolveFrom(context),
          border: Border.all(
            color: XfTokens.brandPrimary.resolveFrom(context),
            width: XfTokens.border,
          ),
        );
    }
  }
}
