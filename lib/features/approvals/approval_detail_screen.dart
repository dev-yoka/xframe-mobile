import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:xframe_mobile/prototype/fixtures/approval_fixtures.dart';
import 'package:xframe_mobile/prototype/fixtures/quote_fixtures.dart';
import 'package:xframe_mobile/ui/components/xf_button.dart';
import 'package:xframe_mobile/ui/components/xf_card.dart';
import 'package:xframe_mobile/ui/components/xf_section_header.dart';
import 'package:xframe_mobile/ui/components/xf_status_badge.dart';
import 'package:xframe_mobile/ui/tokens.dart';

class ApprovalDetailScreen extends StatelessWidget {
  const ApprovalDetailScreen({required this.approvalId, super.key});

  final String approvalId;

  ApprovalItem? get _item {
    final all = [
      ...ApprovalFixtures.pending,
      ...ApprovalFixtures.resolved,
    ];
    for (final item in all) {
      if (item.id == approvalId) return item;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final item = _item;
    if (item == null) {
      return const CupertinoPageScaffold(
        navigationBar: CupertinoNavigationBar(middle: Text('Approval')),
        child: Center(child: Text('Approval not found')),
      );
    }
    final quote = ApprovalFixtures.quoteForApproval(item);

    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(middle: Text(item.id)),
      child: SafeArea(
        top: false,
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  XfTokens.space4,
                  XfTokens.space4,
                  XfTokens.space4,
                  XfTokens.space4,
                ),
                children: [
                  _Header(item: item),
                  const SizedBox(height: XfTokens.space5),
                  if (quote != null) ...[
                    const XfSectionHeader(
                      title: 'Pricing',
                      padding: EdgeInsets.only(bottom: XfTokens.space2),
                    ),
                    _PricingCard(quote: quote),
                    const SizedBox(height: XfTokens.space5),
                  ],
                  const XfSectionHeader(
                    title: 'Activity',
                    padding: EdgeInsets.only(bottom: XfTokens.space2),
                  ),
                  _TimelineCard(item: item),
                  const SizedBox(height: XfTokens.space5),
                  if (item.resolution == null) ...[
                    const XfSectionHeader(
                      title: 'Policy check',
                      padding: EdgeInsets.only(bottom: XfTokens.space2),
                    ),
                    _PolicyCard(item: item, quote: quote),
                  ],
                ],
              ),
            ),
            if (item.resolution == null) _ActionBar(item: item),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.item});

  final ApprovalItem item;

  @override
  Widget build(BuildContext context) {
    final secondary = CupertinoColors.secondaryLabel.resolveFrom(context);
    final label = CupertinoColors.label.resolveFrom(context);

    final severityBadge = XfStatusBadge(
      label: switch (item.severity) {
        ApprovalSeverity.high => 'High priority',
        ApprovalSeverity.medium => 'Medium priority',
        ApprovalSeverity.low => 'Low priority',
      },
      status: switch (item.severity) {
        ApprovalSeverity.high => XfStatus.rejected,
        ApprovalSeverity.medium => XfStatus.warning,
        ApprovalSeverity.low => XfStatus.info,
      },
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            severityBadge,
            const SizedBox(width: XfTokens.space2),
            if (item.resolution != null)
              XfStatusBadge(
                label: item.resolution == ApprovalResolution.approved
                    ? 'Approved'
                    : 'Rejected',
                status: item.resolution == ApprovalResolution.approved
                    ? XfStatus.approved
                    : XfStatus.rejected,
              ),
          ],
        ),
        const SizedBox(height: XfTokens.space3),
        Text(item.title, style: XfTokens.title2.copyWith(color: label)),
        const SizedBox(height: XfTokens.space1 + 2),
        Text(item.summary, style: XfTokens.body.copyWith(color: secondary)),
        const SizedBox(height: XfTokens.space3),
        Row(
          children: [
            Icon(CupertinoIcons.person_alt_circle,
                size: 16, color: secondary),
            const SizedBox(width: XfTokens.space1 + 2),
            Text(item.requester,
                style: XfTokens.footnote.copyWith(color: secondary)),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: XfTokens.space2),
              child: Text('·'),
            ),
            Icon(CupertinoIcons.clock, size: 14, color: secondary),
            const SizedBox(width: XfTokens.space1 + 2),
            Text(item.requestedAt,
                style: XfTokens.footnote.copyWith(color: secondary)),
          ],
        ),
      ],
    );
  }
}

class _PricingCard extends StatelessWidget {
  const _PricingCard({required this.quote});

  final QuoteFixture quote;

  @override
  Widget build(BuildContext context) {
    return XfCard(
      elevation: XfCardElevation.raised,
      padding: const EdgeInsets.symmetric(
        horizontal: XfTokens.space4,
        vertical: XfTokens.space3 + 2,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  quote.corridor,
                  style: XfTokens.title3.copyWith(
                    color: CupertinoColors.label.resolveFrom(context),
                  ),
                ),
              ),
              Text(
                quote.id,
                style: XfTokens.monoCaption.copyWith(
                  color:
                      CupertinoColors.secondaryLabel.resolveFrom(context),
                ),
              ),
            ],
          ),
          const SizedBox(height: XfTokens.space3),
          _Row(label: 'Amount', value: quote.amount),
          _Row(label: 'In USD', value: quote.amountUsd),
          _Row(label: 'Mid rate', value: quote.midRate),
          _Row(
            label: 'Spread',
            value: '${quote.spreadBps} bps',
            valueColor: quote.isOverPolicy
                ? XfTokens.revenueNegative
                : XfTokens.revenuePositive,
          ),
          _Row(label: 'All-in', value: quote.allInRate, emphasize: true),
          _Row(label: 'Fee', value: quote.fee),
          const SizedBox(height: XfTokens.space2),
          Container(
            height: XfTokens.hairline,
            color: CupertinoColors.separator.resolveFrom(context),
          ),
          const SizedBox(height: XfTokens.space2 + 2),
          _Row(label: 'Partner', value: quote.partner, valueIsMono: false),
          _Row(label: 'Submitted', value: quote.submittedAt, valueIsMono: false),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.label,
    required this.value,
    this.valueColor,
    this.valueIsMono = true,
    this.emphasize = false,
  });

  final String label;
  final String value;
  final CupertinoDynamicColor? valueColor;
  final bool valueIsMono;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    final secondary = CupertinoColors.secondaryLabel.resolveFrom(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: XfTokens.space1 + 2),
      child: Row(
        children: [
          Expanded(
            child: Text(label,
                style: XfTokens.subhead.copyWith(color: secondary)),
          ),
          Text(
            value,
            style: (valueIsMono ? XfTokens.monoBody : XfTokens.subhead)
                .copyWith(
              color: (valueColor ?? CupertinoColors.label).resolveFrom(context),
              fontWeight: emphasize ? FontWeight.w700 : null,
            ),
          ),
        ],
      ),
    );
  }
}

class _TimelineCard extends StatelessWidget {
  const _TimelineCard({required this.item});

  final ApprovalItem item;

  @override
  Widget build(BuildContext context) {
    final steps = <_Step>[
      _Step(
        icon: CupertinoIcons.person_alt_circle,
        title: 'Submitted by ${item.requester}',
        subtitle: item.requestedAt,
        done: true,
      ),
      _Step(
        icon: CupertinoIcons.checkmark_shield,
        title: 'Policy check',
        subtitle: item.severity == ApprovalSeverity.high
            ? 'Exception required'
            : 'Within policy',
        done: true,
      ),
      _Step(
        icon: CupertinoIcons.person_2,
        title: item.resolution != null
            ? (item.resolution == ApprovalResolution.approved
                ? 'Approved by you'
                : 'Rejected by you')
            : 'Awaiting your decision',
        subtitle: item.resolution != null ? item.requestedAt : null,
        done: item.resolution != null,
        active: item.resolution == null,
      ),
    ];

    return XfCard(
      elevation: XfCardElevation.raised,
      padding: const EdgeInsets.symmetric(
        horizontal: XfTokens.space4,
        vertical: XfTokens.space3,
      ),
      child: Column(
        children: [
          for (var i = 0; i < steps.length; i++)
            _StepRow(step: steps[i], isLast: i == steps.length - 1),
        ],
      ),
    );
  }
}

class _Step {
  const _Step({
    required this.icon,
    required this.title,
    this.subtitle,
    this.done = false,
    this.active = false,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final bool done;
  final bool active;
}

class _StepRow extends StatelessWidget {
  const _StepRow({required this.step, required this.isLast});

  final _Step step;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final brand = XfTokens.brandPrimary.resolveFrom(context);
    final faded =
        CupertinoColors.tertiaryLabel.resolveFrom(context);
    final dotColor = step.done
        ? XfTokens.approvalApproved.resolveFrom(context)
        : step.active
            ? brand
            : faded;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 28,
                height: 28,
                alignment: Alignment.center,
                margin: const EdgeInsets.only(top: 2),
                decoration: BoxDecoration(
                  color: dotColor.withOpacity(0.14),
                  shape: BoxShape.circle,
                  border: Border.all(color: dotColor.withOpacity(0.45)),
                ),
                child: Icon(step.icon, size: 14, color: dotColor),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    margin: const EdgeInsets.symmetric(vertical: 2),
                    color: faded.withOpacity(0.5),
                  ),
                ),
            ],
          ),
          const SizedBox(width: XfTokens.space3),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                top: 4,
                bottom: isLast ? 0 : XfTokens.space3,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    step.title,
                    style: XfTokens.subhead.copyWith(
                      color: CupertinoColors.label.resolveFrom(context),
                      fontWeight:
                          step.active ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                  if (step.subtitle != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(
                        step.subtitle!,
                        style: XfTokens.footnote.copyWith(color: faded),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PolicyCard extends StatelessWidget {
  const _PolicyCard({required this.item, required this.quote});

  final ApprovalItem item;
  final QuoteFixture? quote;

  @override
  Widget build(BuildContext context) {
    final overPolicy = quote?.isOverPolicy ?? false;
    final color =
        overPolicy ? XfTokens.warning : XfTokens.approvalApproved;
    final resolved = color.resolveFrom(context);

    return XfCard(
      elevation: XfCardElevation.raised,
      padding: const EdgeInsets.all(XfTokens.space4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: resolved.withOpacity(0.14),
              shape: BoxShape.circle,
            ),
            child: Icon(
              overPolicy
                  ? CupertinoIcons.exclamationmark_triangle_fill
                  : CupertinoIcons.checkmark_seal_fill,
              size: 18,
              color: resolved,
            ),
          ),
          const SizedBox(width: XfTokens.space3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  overPolicy
                      ? 'Exception requires your sign-off'
                      : 'Within policy thresholds',
                  style: XfTokens.headline.copyWith(
                    color: CupertinoColors.label.resolveFrom(context),
                  ),
                ),
                const SizedBox(height: XfTokens.space1),
                Text(
                  overPolicy
                      ? 'Spread exceeds the tier limit. Approving acknowledges the exception and records it in the audit log.'
                      : 'All checks passed: spread, fee, and partner tier are within thresholds.',
                  style: XfTokens.subhead.copyWith(
                    color: CupertinoColors.secondaryLabel.resolveFrom(context),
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

class _ActionBar extends StatelessWidget {
  const _ActionBar({required this.item});

  final ApprovalItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        XfTokens.space4,
        XfTokens.space3,
        XfTokens.space4,
        MediaQuery.viewPaddingOf(context).bottom + XfTokens.space2,
      ),
      decoration: BoxDecoration(
        color:
            CupertinoColors.systemBackground.resolveFrom(context),
        border: Border(
          top: BorderSide(
            color: CupertinoColors.separator.resolveFrom(context),
            width: XfTokens.hairline,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: XfButton(
              label: 'Reject',
              variant: XfButtonVariant.secondary,
              icon: CupertinoIcons.xmark,
              onPressed: () => _showConfirm(context, approved: false),
            ),
          ),
          const SizedBox(width: XfTokens.space3),
          Expanded(
            flex: 2,
            child: XfButton(
              label: 'Approve',
              icon: CupertinoIcons.checkmark,
              onPressed: () => _showConfirm(context, approved: true),
            ),
          ),
        ],
      ),
    );
  }

  void _showConfirm(BuildContext context, {required bool approved}) {
    HapticFeedback.mediumImpact();
    showCupertinoDialog<void>(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        title: Text(approved ? 'Approve ${item.id}?' : 'Reject ${item.id}?'),
        content: Padding(
          padding: const EdgeInsets.only(top: XfTokens.space2),
          child: Text(
            approved
                ? 'This will record an approval in the audit log. (Prototype — no live action taken.)'
                : 'The requester will be notified. (Prototype — no live action taken.)',
          ),
        ),
        actions: [
          CupertinoDialogAction(
            isDestructiveAction: !approved,
            onPressed: () {
              Navigator.of(ctx).pop();
              context.pop();
            },
            child: Text(approved ? 'Approve' : 'Reject'),
          ),
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }
}
