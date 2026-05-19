import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:xframe_mobile/ui/components/xf_button.dart';
import 'package:xframe_mobile/ui/components/xf_status_badge.dart';
import 'package:xframe_mobile/ui/tokens.dart';

/// Tool approval sheet (Phase 7). Shows what the agent wants to do,
/// a before/after diff, and policy state — with Approve/Reject/Edit.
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
    final previousSpread = spreadBps - 5;

    return CupertinoPopupSurface(
      child: SafeArea(
        top: false,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * 0.86,
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              XfTokens.space4,
              XfTokens.space2,
              XfTokens.space4,
              XfTokens.space2,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 38,
                    height: 4,
                    margin: const EdgeInsets.only(top: XfTokens.space2),
                    decoration: BoxDecoration(
                      color: CupertinoColors.separator.resolveFrom(context),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: XfTokens.space4),
                Flexible(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _Header(quoteId: quoteId, overPolicy: overPolicy),
                        const SizedBox(height: XfTokens.space4),
                        _ArgsCard(
                          corridor: corridor,
                          spreadBps: spreadBps,
                          previousSpread: previousSpread,
                        ),
                        const SizedBox(height: XfTokens.space3),
                        _PolicyCard(overPolicy: overPolicy),
                        const SizedBox(height: XfTokens.space5),
                      ],
                    ),
                  ),
                ),
                _Actions(
                  overPolicy: overPolicy,
                  onApprove: () {
                    HapticFeedback.mediumImpact();
                    Navigator.of(context).pop();
                  },
                  onReject: () {
                    HapticFeedback.lightImpact();
                    Navigator.of(context).pop();
                  },
                  onEdit: () {
                    HapticFeedback.selectionClick();
                    Navigator.of(context).pop();
                  },
                ),
                const SizedBox(height: XfTokens.space2),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.quoteId, required this.overPolicy});

  final String quoteId;
  final bool overPolicy;

  @override
  Widget build(BuildContext context) {
    final brand = XfTokens.brandPrimary.resolveFrom(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 36,
              height: 36,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: brand.withOpacity(0.14),
                borderRadius: BorderRadius.circular(XfTokens.radiusMd),
              ),
              child: Icon(CupertinoIcons.wand_stars, size: 18, color: brand),
            ),
            const SizedBox(width: XfTokens.space3),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Approve agent action',
                    style: XfTokens.title3.copyWith(
                      color: CupertinoColors.label.resolveFrom(context),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Tool: set_fx_spread · target $quoteId',
                    style: XfTokens.footnote.copyWith(
                      color:
                          CupertinoColors.secondaryLabel.resolveFrom(context),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: XfTokens.space3),
        XfStatusBadge(
          label: overPolicy ? 'Exception required' : 'Within policy',
          status: overPolicy ? XfStatus.warning : XfStatus.approved,
        ),
      ],
    );
  }
}

class _ArgsCard extends StatelessWidget {
  const _ArgsCard({
    required this.corridor,
    required this.spreadBps,
    required this.previousSpread,
  });

  final String corridor;
  final int spreadBps;
  final int previousSpread;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(XfTokens.space4),
      decoration: BoxDecoration(
        color:
            CupertinoColors.tertiarySystemFill.resolveFrom(context),
        borderRadius: BorderRadius.circular(XfTokens.radiusLg),
        border: Border.all(
          color: CupertinoColors.separator.resolveFrom(context),
          width: XfTokens.hairline,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'PROPOSED CHANGES',
            style: XfTokens.eyebrow.copyWith(
              color: CupertinoColors.secondaryLabel.resolveFrom(context),
            ),
          ),
          const SizedBox(height: XfTokens.space3),
          _DiffRow(
            label: 'Corridor',
            before: corridor,
            after: corridor,
            unchanged: true,
          ),
          _DiffRow(
            label: 'Spread',
            before: '$previousSpread bps',
            after: '$spreadBps bps',
          ),
          _DiffRow(
            label: 'Effective',
            before: 'now',
            after: 'now',
            unchanged: true,
          ),
        ],
      ),
    );
  }
}

class _DiffRow extends StatelessWidget {
  const _DiffRow({
    required this.label,
    required this.before,
    required this.after,
    this.unchanged = false,
  });

  final String label;
  final String before;
  final String after;
  final bool unchanged;

  @override
  Widget build(BuildContext context) {
    final secondary = CupertinoColors.secondaryLabel.resolveFrom(context);
    final labelColor = CupertinoColors.label.resolveFrom(context);
    final brand = XfTokens.brandPrimary.resolveFrom(context);
    final red = CupertinoColors.systemRed.resolveFrom(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: XfTokens.space1 + 2),
      child: Row(
        children: [
          SizedBox(
            width: 88,
            child: Text(
              label,
              style: XfTokens.footnote.copyWith(color: secondary),
            ),
          ),
          Expanded(
            child: unchanged
                ? Text(
                    after,
                    style: XfTokens.subhead.copyWith(color: labelColor),
                  )
                : Row(
                    children: [
                      Text(
                        before,
                        style: XfTokens.monoCaption.copyWith(
                          color: red,
                          decoration: TextDecoration.lineThrough,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(width: XfTokens.space2),
                      Icon(
                        CupertinoIcons.arrow_right,
                        size: 12,
                        color: secondary,
                      ),
                      const SizedBox(width: XfTokens.space2),
                      Text(
                        after,
                        style: XfTokens.monoCaption.copyWith(
                          color: brand,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _PolicyCard extends StatelessWidget {
  const _PolicyCard({required this.overPolicy});

  final bool overPolicy;

  @override
  Widget build(BuildContext context) {
    final color = overPolicy
        ? XfTokens.warning.resolveFrom(context)
        : XfTokens.approvalApproved.resolveFrom(context);
    return Container(
      padding: const EdgeInsets.all(XfTokens.space3 + 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(XfTokens.radiusMd),
        border: Border.all(color: color.withOpacity(0.25)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            overPolicy
                ? CupertinoIcons.exclamationmark_triangle_fill
                : CupertinoIcons.checkmark_seal_fill,
            size: 18,
            color: color,
          ),
          const SizedBox(width: XfTokens.space2 + 2),
          Expanded(
            child: Text(
              overPolicy
                  ? 'This spread exceeds the 90 bps policy max. Approving will log an exception.'
                  : 'All policy checks pass. Safe to apply.',
              style: XfTokens.footnote.copyWith(
                color: CupertinoColors.label.resolveFrom(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Actions extends StatelessWidget {
  const _Actions({
    required this.overPolicy,
    required this.onApprove,
    required this.onReject,
    required this.onEdit,
  });

  final bool overPolicy;
  final VoidCallback onApprove;
  final VoidCallback onReject;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        XfButton(
          label: overPolicy ? 'Approve with exception' : 'Approve',
          icon: CupertinoIcons.checkmark,
          fullWidth: true,
          onPressed: onApprove,
        ),
        const SizedBox(height: XfTokens.space2 + 2),
        Row(
          children: [
            Expanded(
              child: XfButton(
                label: 'Edit',
                variant: XfButtonVariant.secondary,
                icon: CupertinoIcons.pencil,
                onPressed: onEdit,
              ),
            ),
            const SizedBox(width: XfTokens.space2 + 2),
            Expanded(
              child: XfButton(
                label: 'Reject',
                variant: XfButtonVariant.secondary,
                icon: CupertinoIcons.xmark,
                onPressed: onReject,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
