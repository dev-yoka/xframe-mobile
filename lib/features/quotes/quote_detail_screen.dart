import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:xframe_mobile/features/tools/tool_approval_sheet.dart';
import 'package:xframe_mobile/prototype/fixtures/quote_fixtures.dart';
import 'package:xframe_mobile/ui/components/xf_button.dart';
import 'package:xframe_mobile/ui/components/xf_card.dart';
import 'package:xframe_mobile/ui/components/xf_section_header.dart';
import 'package:xframe_mobile/ui/components/xf_status_badge.dart';
import 'package:xframe_mobile/ui/tokens.dart';

class QuoteDetailScreen extends StatelessWidget {
  const QuoteDetailScreen({required this.quoteId, super.key});

  final String quoteId;

  XfStatus _statusFor(QuoteStatus s) => switch (s) {
        QuoteStatus.pending => XfStatus.pending,
        QuoteStatus.approved => XfStatus.approved,
        QuoteStatus.rejected => XfStatus.rejected,
        QuoteStatus.review => XfStatus.warning,
      };

  String _statusLabel(QuoteStatus s) => switch (s) {
        QuoteStatus.pending => 'Pending',
        QuoteStatus.approved => 'Approved',
        QuoteStatus.rejected => 'Rejected',
        QuoteStatus.review => 'FX review',
      };

  @override
  Widget build(BuildContext context) {
    final quote = QuoteFixtures.byId(quoteId);

    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(middle: Text(quote.id)),
      child: SafeArea(
        top: false,
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(XfTokens.space4),
                children: [
                  _SummaryHeader(quote: quote),
                  const SizedBox(height: XfTokens.space5),
                  XfStatusBadge(
                    label: _statusLabel(quote.status),
                    status: _statusFor(quote.status),
                  ),
                  const SizedBox(height: XfTokens.space5),
                  const XfSectionHeader(
                    title: 'Pricing breakdown',
                    padding: EdgeInsets.only(bottom: XfTokens.space2),
                  ),
                  _PricingCard(quote: quote),
                  const SizedBox(height: XfTokens.space5),
                  const XfSectionHeader(
                    title: 'Counterparty',
                    padding: EdgeInsets.only(bottom: XfTokens.space2),
                  ),
                  _PartnerCard(quote: quote),
                  const SizedBox(height: XfTokens.space5),
                  const XfSectionHeader(
                    title: 'Audit trail',
                    padding: EdgeInsets.only(bottom: XfTokens.space2),
                  ),
                  _AuditCard(quote: quote),
                ],
              ),
            ),
            _ActionBar(quote: quote),
          ],
        ),
      ),
    );
  }
}

class _SummaryHeader extends StatelessWidget {
  const _SummaryHeader({required this.quote});

  final QuoteFixture quote;

  @override
  Widget build(BuildContext context) {
    final label = CupertinoColors.label.resolveFrom(context);
    final secondary = CupertinoColors.secondaryLabel.resolveFrom(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          quote.corridor,
          style: XfTokens.largeTitle.copyWith(color: label),
        ),
        const SizedBox(height: XfTokens.space1 + 2),
        Text(
          '${quote.amount}  ·  ${quote.amountUsd}',
          style: XfTokens.body.copyWith(color: secondary),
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
          _Row(label: 'Mid rate', value: quote.midRate, mono: true),
          _Row(
            label: 'Spread',
            value: '${quote.spreadBps} bps',
            mono: true,
            valueColor: quote.isOverPolicy
                ? XfTokens.revenueNegative
                : XfTokens.revenuePositive,
          ),
          _Row(label: 'Fee', value: quote.fee, mono: true),
          const SizedBox(height: XfTokens.space1),
          Container(
            height: XfTokens.hairline,
            color: CupertinoColors.separator.resolveFrom(context),
          ),
          const SizedBox(height: XfTokens.space2),
          _Row(
            label: 'All-in rate',
            value: quote.allInRate,
            mono: true,
            emphasize: true,
          ),
          const SizedBox(height: XfTokens.space2),
          Container(
            padding: const EdgeInsets.all(XfTokens.space3),
            decoration: BoxDecoration(
              color: (quote.isOverPolicy
                      ? XfTokens.warning
                      : XfTokens.approvalApproved)
                  .resolveFrom(context)
                  .withOpacity(0.1),
              borderRadius: BorderRadius.circular(XfTokens.radiusMd),
              border: Border.all(
                color: (quote.isOverPolicy
                        ? XfTokens.warning
                        : XfTokens.approvalApproved)
                    .resolveFrom(context)
                    .withOpacity(0.25),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  quote.isOverPolicy
                      ? CupertinoIcons.exclamationmark_triangle_fill
                      : CupertinoIcons.checkmark_seal_fill,
                  size: 16,
                  color: (quote.isOverPolicy
                          ? XfTokens.warning
                          : XfTokens.approvalApproved)
                      .resolveFrom(context),
                ),
                const SizedBox(width: XfTokens.space2),
                Expanded(
                  child: Text(
                    quote.isOverPolicy
                        ? '${quote.spreadBps - quote.policyMaxBps} bps over policy max (${quote.policyMaxBps} bps).'
                        : 'Within policy max ${quote.policyMaxBps} bps.',
                    style: XfTokens.footnote.copyWith(
                      color: CupertinoColors.label.resolveFrom(context),
                    ),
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

class _Row extends StatelessWidget {
  const _Row({
    required this.label,
    required this.value,
    this.mono = false,
    this.valueColor,
    this.emphasize = false,
  });

  final String label;
  final String value;
  final bool mono;
  final CupertinoDynamicColor? valueColor;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: XfTokens.space1 + 2),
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
            style: (mono ? XfTokens.monoBody : XfTokens.subhead).copyWith(
              color: (valueColor ?? CupertinoColors.label).resolveFrom(context),
              fontWeight: emphasize ? FontWeight.w700 : null,
              fontSize: emphasize ? 18 : null,
            ),
          ),
        ],
      ),
    );
  }
}

class _PartnerCard extends StatelessWidget {
  const _PartnerCard({required this.quote});

  final QuoteFixture quote;

  @override
  Widget build(BuildContext context) {
    return XfCard(
      elevation: XfCardElevation.raised,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: XfTokens.brandPrimary.resolveFrom(context).withOpacity(0.14),
                  borderRadius: BorderRadius.circular(XfTokens.radiusMd),
                ),
                child: Icon(
                  CupertinoIcons.building_2_fill,
                  size: 18,
                  color: XfTokens.brandPrimary.resolveFrom(context),
                ),
              ),
              const SizedBox(width: XfTokens.space3),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      quote.partner,
                      style: XfTokens.headline.copyWith(
                        color: CupertinoColors.label.resolveFrom(context),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Submitted by ${quote.submittedBy}',
                      style: XfTokens.footnote.copyWith(
                        color: CupertinoColors.secondaryLabel
                            .resolveFrom(context),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AuditCard extends StatelessWidget {
  const _AuditCard({required this.quote});

  final QuoteFixture quote;

  @override
  Widget build(BuildContext context) {
    final entries = [
      ('Submitted', quote.submittedAt, CupertinoIcons.paperplane_fill),
      ('Pricing check', 'Auto · ${quote.spreadBps} bps spread',
          CupertinoIcons.cube_box_fill),
      if (quote.isOverPolicy)
        ('Policy exception', 'Requires sign-off',
            CupertinoIcons.exclamationmark_shield_fill),
      if (quote.status == QuoteStatus.approved)
        ('Approved', 'Today · within tier limits',
            CupertinoIcons.checkmark_seal_fill),
    ];

    return XfCard(
      elevation: XfCardElevation.raised,
      child: Column(
        children: [
          for (var i = 0; i < entries.length; i++) ...[
            Row(
              children: [
                Icon(
                  entries[i].$3,
                  size: 18,
                  color: CupertinoColors.secondaryLabel.resolveFrom(context),
                ),
                const SizedBox(width: XfTokens.space3),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        entries[i].$1,
                        style: XfTokens.subhead.copyWith(
                          color: CupertinoColors.label.resolveFrom(context),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        entries[i].$2,
                        style: XfTokens.footnote.copyWith(
                          color: CupertinoColors.secondaryLabel
                              .resolveFrom(context),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (i < entries.length - 1)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: XfTokens.space2),
                child: Container(
                  height: XfTokens.hairline,
                  color: CupertinoColors.separator.resolveFrom(context),
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _ActionBar extends StatelessWidget {
  const _ActionBar({required this.quote});

  final QuoteFixture quote;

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
        color: CupertinoColors.systemBackground.resolveFrom(context),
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
              label: 'Open in Agent',
              variant: XfButtonVariant.secondary,
              icon: CupertinoIcons.chat_bubble_text_fill,
              onPressed: () => context.go('/'),
            ),
          ),
          const SizedBox(width: XfTokens.space3),
          Expanded(
            flex: 2,
            child: XfButton(
              label: quote.status == QuoteStatus.pending
                  ? 'Review approval'
                  : 'View details',
              icon: CupertinoIcons.checkmark_shield,
              onPressed: () => showToolApprovalSheet(
                context,
                quoteId: quote.id,
                corridor: quote.corridor,
                spreadBps: quote.spreadBps,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
