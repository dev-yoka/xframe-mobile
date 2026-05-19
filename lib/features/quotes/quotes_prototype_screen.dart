import 'package:flutter/cupertino.dart';
import 'package:xframe_mobile/features/tools/tool_approval_sheet.dart';
import 'package:xframe_mobile/ui/tokens.dart';

/// Quotes browse + approval UI prototype (Phase 8 preview).
class QuotesPrototypeScreen extends StatelessWidget {
  const QuotesPrototypeScreen({super.key});

  static const _quotes = [
    _QuoteRow(
      id: 'Q-1042',
      corridor: 'MXN → USD',
      amount: 'MXN 250,000',
      spreadBps: 92,
      status: _QuoteStatus.pending,
    ),
    _QuoteRow(
      id: 'Q-1038',
      corridor: 'EUR → GBP',
      amount: 'EUR 18,000',
      spreadBps: 64,
      status: _QuoteStatus.approved,
    ),
    _QuoteRow(
      id: 'Q-1031',
      corridor: 'USD → MXN',
      amount: 'USD 50,000',
      spreadBps: 98,
      status: _QuoteStatus.review,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: CustomScrollView(
        slivers: [
          const CupertinoSliverNavigationBar(
            largeTitle: Text('Quotes'),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                XfTokens.space4,
                0,
                XfTokens.space4,
                XfTokens.space3,
              ),
              child: CupertinoSearchTextField(
                placeholder: 'Search quotes or corridors',
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final quote = _quotes[index];
                return _QuoteCard(
                  quote: quote,
                  onTap: () => showToolApprovalSheet(
                    context,
                    quoteId: quote.id,
                    corridor: quote.corridor,
                    spreadBps: quote.spreadBps,
                  ),
                );
              },
              childCount: _quotes.length,
            ),
          ),
        ],
      ),
    );
  }
}

enum _QuoteStatus { pending, approved, review }

class _QuoteRow {
  const _QuoteRow({
    required this.id,
    required this.corridor,
    required this.amount,
    required this.spreadBps,
    required this.status,
  });

  final String id;
  final String corridor;
  final String amount;
  final int spreadBps;
  final _QuoteStatus status;
}

class _QuoteCard extends StatelessWidget {
  const _QuoteCard({
    required this.quote,
    required this.onTap,
  });

  final _QuoteRow quote;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final (label, color) = switch (quote.status) {
      _QuoteStatus.pending => ('Pending', XfTokens.approvalPending),
      _QuoteStatus.approved => ('Approved', XfTokens.approvalApproved),
      _QuoteStatus.review => ('FX review', XfTokens.warning),
    };

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: XfTokens.space4,
        vertical: XfTokens.space2,
      ),
      child: CupertinoButton(
        padding: EdgeInsets.zero,
        onPressed: onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(XfTokens.space4),
          decoration: BoxDecoration(
            color: CupertinoDynamicColor.resolve(
              CupertinoColors.secondarySystemGroupedBackground,
              context,
            ),
            borderRadius: BorderRadius.circular(XfTokens.radiusLg),
            border: Border.all(
              color: CupertinoColors.separator.resolveFrom(context),
              width: XfTokens.hairline,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    quote.id,
                    style: XfTokens.monoBody.copyWith(
                      color: CupertinoColors.label.resolveFrom(context),
                    ),
                  ),
                  const Spacer(),
                  _StatusChip(label: label, color: color),
                ],
              ),
              const SizedBox(height: XfTokens.space2),
              Text(
                quote.corridor,
                style: XfTokens.headline.copyWith(
                  color: CupertinoColors.label.resolveFrom(context),
                ),
              ),
              const SizedBox(height: XfTokens.space1),
              Text(
                '${quote.amount} · ${quote.spreadBps} bps',
                style: XfTokens.subhead.copyWith(
                  color: CupertinoColors.secondaryLabel.resolveFrom(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.label, required this.color});

  final String label;
  final CupertinoDynamicColor color;

  @override
  Widget build(BuildContext context) {
    final resolved = color.resolveFrom(context);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: XfTokens.space2,
        vertical: XfTokens.space1,
      ),
      decoration: BoxDecoration(
        color: resolved.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(XfTokens.radiusSm),
      ),
      child: Text(
        label,
        style: XfTokens.caption1.copyWith(
          color: resolved,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
