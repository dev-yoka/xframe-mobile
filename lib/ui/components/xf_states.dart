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
    super.key,
  });

  final String title;
  final String? description;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(XfTokens.space6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: 48,
                color: CupertinoDynamicColor.resolve(
                  CupertinoColors.tertiaryLabel,
                  context,
                ),
              ),
              const SizedBox(height: XfTokens.space4),
            ],
            Text(
              title,
              style: XfTokens.headline,
              textAlign: TextAlign.center,
            ),
            if (description != null) ...[
              const SizedBox(height: XfTokens.space2),
              Text(
                description!,
                style: XfTokens.footnote.copyWith(
                  color: CupertinoDynamicColor.resolve(
                    CupertinoColors.secondaryLabel,
                    context,
                  ),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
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
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(XfTokens.space6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              CupertinoIcons.exclamationmark_triangle,
              size: 48,
              color: CupertinoColors.systemOrange.resolveFrom(context),
            ),
            const SizedBox(height: XfTokens.space4),
            Text(
              message,
              style: XfTokens.body,
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: XfTokens.space4),
              XfButton(
                label: 'Try again',
                onPressed: onRetry,
                variant: XfButtonVariant.secondary,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
