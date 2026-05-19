import 'package:flutter/cupertino.dart';
import 'package:xframe_mobile/ui/components/xf_button.dart';
import 'package:xframe_mobile/ui/tokens.dart';

class XfLoadingIndicator extends StatelessWidget {
  const XfLoadingIndicator({this.label, super.key});

  final String? label;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CupertinoActivityIndicator(radius: 14),
          if (label != null) ...[
            const SizedBox(height: XfTokens.space3),
            Text(
              label!,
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
    );
  }
}

class XfEmptyState extends StatelessWidget {
  const XfEmptyState({
    required this.title,
    this.description,
    this.icon,
    this.action,
    super.key,
  });

  final String title;
  final String? description;
  final IconData? icon;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final brand = XfTokens.brandPrimary.resolveFrom(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: XfTokens.space8,
          vertical: XfTokens.space6,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null)
              _IconHalo(icon: icon!, color: brand),
            const SizedBox(height: XfTokens.space5),
            Text(
              title,
              style: XfTokens.title3.copyWith(
                color: CupertinoColors.label.resolveFrom(context),
              ),
              textAlign: TextAlign.center,
            ),
            if (description != null) ...[
              const SizedBox(height: XfTokens.space2),
              Text(
                description!,
                style: XfTokens.subhead.copyWith(
                  color: CupertinoDynamicColor.resolve(
                    CupertinoColors.secondaryLabel,
                    context,
                  ),
                ),
                textAlign: TextAlign.center,
              ),
            ],
            if (action != null) ...[
              const SizedBox(height: XfTokens.space5),
              action!,
            ],
          ],
        ),
      ),
    );
  }
}

class _IconHalo extends StatelessWidget {
  const _IconHalo({required this.icon, required this.color});

  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 88,
      height: 88,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            color.withOpacity(0.18),
            color.withOpacity(0.04),
            color.withOpacity(0),
          ],
          stops: const [0.0, 0.7, 1.0],
        ),
      ),
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color.withOpacity(0.12),
          border: Border.all(
            color: color.withOpacity(0.2),
            width: XfTokens.hairline,
          ),
        ),
        child: Icon(icon, size: 26, color: color),
      ),
    );
  }
}

class XfErrorView extends StatelessWidget {
  const XfErrorView({
    required this.message,
    this.onRetry,
    super.key,
  });

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final orange = CupertinoColors.systemOrange.resolveFrom(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: XfTokens.space8,
          vertical: XfTokens.space6,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _IconHalo(
              icon: CupertinoIcons.exclamationmark_triangle_fill,
              color: orange,
            ),
            const SizedBox(height: XfTokens.space5),
            Text(
              'Something went wrong',
              style: XfTokens.title3.copyWith(
                color: CupertinoColors.label.resolveFrom(context),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: XfTokens.space2),
            Text(
              message,
              style: XfTokens.subhead.copyWith(
                color: CupertinoColors.secondaryLabel.resolveFrom(context),
              ),
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: XfTokens.space5),
              XfButton(
                label: 'Try again',
                onPressed: onRetry,
                variant: XfButtonVariant.secondary,
                icon: CupertinoIcons.refresh,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
