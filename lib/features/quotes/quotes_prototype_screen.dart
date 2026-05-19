import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:xframe_mobile/prototype/fixtures/quote_fixtures.dart';
import 'package:xframe_mobile/ui/components/xf_section_header.dart';
import 'package:xframe_mobile/ui/components/xf_states.dart';
import 'package:xframe_mobile/ui/components/xf_status_badge.dart';
import 'package:xframe_mobile/ui/tokens.dart';

/// Quotes browse prototype with filters, search, and tap-through to detail.
class QuotesPrototypeScreen extends StatefulWidget {
  const QuotesPrototypeScreen({super.key});

  @override
  State<QuotesPrototypeScreen> createState() => _QuotesPrototypeScreenState();
}

class _QuotesPrototypeScreenState extends State<QuotesPrototypeScreen> {
  String _query = '';
  _QuoteFilter _filter = _QuoteFilter.all;

  List<QuoteFixture> _visible() {
    var list = QuoteFixtures.all;
    list = switch (_filter) {
      _QuoteFilter.all => list,
      _QuoteFilter.pending =>
        list.where((q) => q.status == QuoteStatus.pending).toList(),
      _QuoteFilter.review =>
        list.where((q) => q.status == QuoteStatus.review).toList(),
      _QuoteFilter.approved =>
        list.where((q) => q.status == QuoteStatus.approved).toList(),
    };
    if (_query.isEmpty) return list;
    final q = _query.toLowerCase();
    return list
        .where((row) =>
            row.id.toLowerCase().contains(q) ||
            row.corridor.toLowerCase().contains(q) ||
            row.partner.toLowerCase().contains(q))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final visible = _visible();

    return CupertinoPageScaffold(
      child: CustomScrollView(
        slivers: [
          const CupertinoSliverNavigationBar(largeTitle: Text('Quotes')),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                XfTokens.space4,
                0,
                XfTokens.space4,
                XfTokens.space2,
              ),
              child: CupertinoSearchTextField(
                placeholder: 'Search quotes, corridors, or partners',
                onChanged: (v) => setState(() => _query = v.trim()),
              ),
            ),
          ),
          SliverToBoxAdapter(child: _FilterRow(
            value: _filter,
            onChanged: (f) => setState(() => _filter = f),
          )),
          if (visible.isEmpty)
            const SliverFillRemaining(
              hasScrollBody: false,
              child: XfEmptyState(
                title: 'No quotes match',
                description: 'Adjust your search or filters.',
                icon: CupertinoIcons.doc_text_search,
              ),
            )
          else ...[
            const SliverToBoxAdapter(
              child: XfSectionHeader(title: 'Active'),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final quote = visible[index];
                  return _QuoteCard(
                    quote: quote,
                    onTap: () => context.push('/quotes/${quote.id}'),
                  );
                },
                childCount: visible.length,
              ),
            ),
            const SliverToBoxAdapter(
              child: SizedBox(height: XfTokens.space8),
            ),
          ],
        ],
      ),
    );
  }
}

enum _QuoteFilter { all, pending, review, approved }

class _FilterRow extends StatelessWidget {
  const _FilterRow({required this.value, required this.onChanged});

  final _QuoteFilter value;
  final ValueChanged<_QuoteFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    final chips = [
      (_QuoteFilter.all, 'All', QuoteFixtures.all.length),
      (
        _QuoteFilter.pending,
        'Pending',
        QuoteFixtures.all.where((q) => q.status == QuoteStatus.pending).length
      ),
      (
        _QuoteFilter.review,
        'Review',
        QuoteFixtures.all.where((q) => q.status == QuoteStatus.review).length
      ),
      (
        _QuoteFilter.approved,
        'Approved',
        QuoteFixtures.all.where((q) => q.status == QuoteStatus.approved).length
      ),
    ];

    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: XfTokens.space4),
        itemCount: chips.length,
        separatorBuilder: (_, __) =>
            const SizedBox(width: XfTokens.space2),
        itemBuilder: (context, index) {
          final c = chips[index];
          return _Chip(
            label: '${c.$2} · ${c.$3}',
            selected: value == c.$1,
            onTap: () => onChanged(c.$1),
          );
        },
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final brand = XfTokens.brandPrimary.resolveFrom(context);
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: XfTokens.motionFast,
        curve: XfTokens.motionStandard,
        padding: const EdgeInsets.symmetric(
          horizontal: XfTokens.space3 + 2,
          vertical: XfTokens.space2,
        ),
        decoration: BoxDecoration(
          color: selected
              ? brand
              : CupertinoColors.tertiarySystemFill.resolveFrom(context),
          borderRadius: BorderRadius.circular(XfTokens.radiusFull),
          border: Border.all(
            color: selected
                ? brand
                : CupertinoColors.separator.resolveFrom(context),
            width: XfTokens.hairline,
          ),
        ),
        child: Text(
          label,
          style: XfTokens.subhead.copyWith(
            color: selected
                ? CupertinoColors.white
                : CupertinoColors.label.resolveFrom(context),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _QuoteCard extends StatelessWidget {
  const _QuoteCard({required this.quote, required this.onTap});

  final QuoteFixture quote;
  final VoidCallback onTap;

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
    final label = CupertinoColors.label.resolveFrom(context);
    final secondary = CupertinoColors.secondaryLabel.resolveFrom(context);

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: XfTokens.space4,
        vertical: XfTokens.space1 + 2,
      ),
      child: CupertinoButton(
        padding: EdgeInsets.zero,
        onPressed: onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(XfTokens.space4),
          decoration: BoxDecoration(
            color: CupertinoColors.secondarySystemBackground.resolveFrom(context),
            borderRadius: BorderRadius.circular(XfTokens.radiusLg),
            border: Border.all(
              color: CupertinoColors.separator.resolveFrom(context),
              width: XfTokens.hairline,
            ),
            boxShadow: XfTokens.shadowSm(context),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    quote.id,
                    style: XfTokens.monoCaption.copyWith(
                      color: secondary,
                      fontSize: 13,
                    ),
                  ),
                  const Spacer(),
                  XfStatusBadge(
                    label: _statusLabel(quote.status),
                    status: _statusFor(quote.status),
                    dense: true,
                  ),
                ],
              ),
              const SizedBox(height: XfTokens.space2),
              Text(
                quote.corridor,
                style: XfTokens.title3.copyWith(color: label),
              ),
              const SizedBox(height: XfTokens.space1),
              Text(
                '${quote.amount}  ·  ${quote.amountUsd}',
                style: XfTokens.subhead.copyWith(color: secondary),
              ),
              const SizedBox(height: XfTokens.space3),
              Container(
                height: XfTokens.hairline,
                color: CupertinoColors.separator.resolveFrom(context),
              ),
              const SizedBox(height: XfTokens.space2 + 2),
              Row(
                children: [
                  _Stat(
                    label: 'Spread',
                    value: '${quote.spreadBps} bps',
                    color: quote.isOverPolicy
                        ? XfTokens.revenueNegative.resolveFrom(context)
                        : XfTokens.revenuePositive.resolveFrom(context),
                  ),
                  const SizedBox(width: XfTokens.space5),
                  _Stat(label: 'All-in', value: quote.allInRate),
                  const Spacer(),
                  Text(
                    quote.partner.split(' · ').first,
                    style: XfTokens.caption1.copyWith(color: secondary),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value, this.color});

  final String label;
  final String value;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: XfTokens.caption2.copyWith(
            color: CupertinoColors.tertiaryLabel.resolveFrom(context),
            letterSpacing: 1,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: XfTokens.monoBody.copyWith(
            color: color ?? CupertinoColors.label.resolveFrom(context),
            fontSize: 15,
          ),
        ),
      ],
    );
  }
}
