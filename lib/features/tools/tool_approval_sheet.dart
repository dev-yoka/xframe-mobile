import 'package:flutter/cupertino.dart';
import 'package:xframe_mobile/ui/tokens.dart';

/// Tool approval sheet prototype (Phase 7 preview).
Future<void> showToolApprovalSheet(
  BuildContext context, {
  required String quoteId,
  required String corridor,
  required int spreadBps,
}) {
  return showCupertinoModalPopup<void>(
    context: context,
    builder: (context) => _ToolApprovalSheet(
      quoteId: quoteId,
      corridor: corridor,
      spreadBps: spreadBps,
    ),
  );
}

class _ToolApprovalSheet extends StatelessWidget {
  const _ToolApprovalSheet({
    required this.quoteId,
    required this.corridor,
    required this.spreadBps,
  });

  final String quoteId;
  final String corridor;
  final int spreadBps;

  @override
  Widget build(BuildContext context) {
    final overPolicy = spreadBps > 90;

    return CupertinoPopupSurface(
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(XfTokens.space4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: CupertinoColors.separator.resolveFrom(context),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: XfTokens.space4),
              Text(
                'Approve pricing tool',
                style: XfTokens.title3.copyWith(
                  color: CupertinoColors.label.resolveFrom(context),
                ),
              ),
              const SizedBox(height: XfTokens.space2),
              Text(
                'The agent wants to apply corridor pricing for $quoteId.',
                style: XfTokens.subhead.copyWith(
                  color: CupertinoColors.secondaryLabel.resolveFrom(context),
                ),
              ),
              const SizedBox(height: XfTokens.space4),
              _DetailRow(label: 'Corridor', value: corridor),
              _DetailRow(label: 'Spread', value: '$spreadBps bps'),
              _DetailRow(
                label: 'Policy',
                value: overPolicy ? 'Over 90 bps max' : 'Within policy',
                valueColor: overPolicy
                    ? XfTokens.revenueNegative
                    : XfTokens.revenuePositive,
              ),
              const SizedBox(height: XfTokens.space6),
              CupertinoButton.filled(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Approve'),
              ),
              CupertinoButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Deny'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.label,
    required this.value,
    this.valueColor,
  });

  final String label;
  final String value;
  final CupertinoDynamicColor? valueColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: XfTokens.space2),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: XfTokens.subhead.copyWith(
                color: CupertinoColors.secondaryLabel.resolveFrom(context),
              ),
            ),
          ),
          Text(
            value,
            style: XfTokens.headline.copyWith(
              color: (valueColor ?? CupertinoColors.label).resolveFrom(context),
            ),
          ),
        ],
      ),
    );
  }
}
