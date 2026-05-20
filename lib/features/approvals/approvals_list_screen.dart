import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:xframe_mobile/prototype/fixtures/approval_fixtures.dart';
import 'package:xframe_mobile/ui/components/xf_grid_background.dart';
import 'package:xframe_mobile/ui/components/xf_section_header.dart';
import 'package:xframe_mobile/ui/components/xf_status_badge.dart';
import 'package:xframe_mobile/ui/tokens.dart';

class ApprovalsListScreen extends StatefulWidget {
  const ApprovalsListScreen({super.key});

  @override
  State<ApprovalsListScreen> createState() => _ApprovalsListScreenState();
}

class _ApprovalsListScreenState extends State<ApprovalsListScreen> {
  int _segment = 0;

  @override
  Widget build(BuildContext context) {
    final pending = ApprovalFixtures.pending;
    final resolved = ApprovalFixtures.resolved;
    final items = _segment == 0 ? pending : resolved;

    return CupertinoPageScaffold(
      child: XfGridBackground(child: CustomScrollView(
        slivers: [
          CupertinoSliverNavigationBar(
            largeTitle: const Text('Approvals'),
            trailing: _PendingCount(count: pending.length),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                XfTokens.space4,
                0,
                XfTokens.space4,
                XfTokens.space3,
              ),
              child: CupertinoSlidingSegmentedControl<int>(
                groupValue: _segment,
                onValueChanged: (v) => setState(() => _segment = v ?? 0),
                children: {
                  0: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: XfTokens.space3,
                      vertical: XfTokens.space1 + 2,
                    ),
                    child: Text(
                      'Pending · ${pending.length}',
                      style: XfTokens.subhead.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  1: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: XfTokens.space3,
                      vertical: XfTokens.space1 + 2,
                    ),
                    child: Text(
                      'Resolved',
                      style: XfTokens.subhead.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                },
              ),
            ),
          ),
          if (_segment == 0)
            const SliverToBoxAdapter(
              child: XfSectionHeader(title: 'Needs your decision'),
            )
          else
            const SliverToBoxAdapter(
              child: XfSectionHeader(title: 'Recently resolved'),
            ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => _ApprovalRow(
                item: items[index],
                onTap: () => context.push('/approvals/${items[index].id}'),
              ),
              childCount: items.length,
            ),
          ),
          const SliverToBoxAdapter(
            child: SizedBox(height: XfTokens.space8),
          ),
        ],
      ),),
    );
  }
}

class _PendingCount extends StatelessWidget {
  const _PendingCount({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    if (count == 0) return const SizedBox.shrink();
    return Container(
      constraints: const BoxConstraints(minWidth: 22),
      padding: const EdgeInsets.symmetric(
        horizontal: 7,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        gradient: XfTokens.brandGradient(context),
        borderRadius: BorderRadius.circular(XfTokens.radiusFull),
      ),
      alignment: Alignment.center,
      child: Text(
        '$count',
        style: XfTokens.caption2.copyWith(
          color: CupertinoColors.white,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _ApprovalRow extends StatelessWidget {
  const _ApprovalRow({required this.item, required this.onTap});

  final ApprovalItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final iconData = switch (item.kind) {
      ApprovalKind.quote => CupertinoIcons.doc_text_fill,
      ApprovalKind.toolCall => CupertinoIcons.wand_stars,
      ApprovalKind.policy => CupertinoIcons.shield_lefthalf_fill,
    };
    final iconColor = switch (item.severity) {
      ApprovalSeverity.high => XfTokens.revenueNegative.resolveFrom(context),
      ApprovalSeverity.medium => XfTokens.warning.resolveFrom(context),
      ApprovalSeverity.low => XfTokens.brandPrimary.resolveFrom(context),
    };

    final badge = item.resolution != null
        ? XfStatusBadge(
            label: item.resolution == ApprovalResolution.approved
                ? 'Approved'
                : 'Rejected',
            status: item.resolution == ApprovalResolution.approved
                ? XfStatus.approved
                : XfStatus.rejected,
            dense: true,
          )
        : XfStatusBadge(
            label: switch (item.severity) {
              ApprovalSeverity.high => 'High',
              ApprovalSeverity.medium => 'Medium',
              ApprovalSeverity.low => 'Low',
            },
            status: switch (item.severity) {
              ApprovalSeverity.high => XfStatus.rejected,
              ApprovalSeverity.medium => XfStatus.warning,
              ApprovalSeverity.low => XfStatus.info,
            },
            dense: true,
          );

    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: onTap,
      child: Container(
        padding: const EdgeInsets.fromLTRB(
          XfTokens.space4,
          XfTokens.space3 + 2,
          XfTokens.space4,
          XfTokens.space3 + 2,
        ),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: CupertinoColors.separator.resolveFrom(context),
              width: XfTokens.hairline,
            ),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 38,
              height: 38,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.14),
                borderRadius: BorderRadius.circular(XfTokens.radiusMd),
              ),
              child: Icon(iconData, size: 18, color: iconColor),
            ),
            const SizedBox(width: XfTokens.space3),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          item.title,
                          style: XfTokens.headline.copyWith(
                            color:
                                CupertinoColors.label.resolveFrom(context),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: XfTokens.space2),
                      badge,
                    ],
                  ),
                  const SizedBox(height: XfTokens.space1),
                  Text(
                    item.summary,
                    style: XfTokens.subhead.copyWith(
                      color:
                          CupertinoColors.secondaryLabel.resolveFrom(context),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: XfTokens.space1 + 2),
                  Row(
                    children: [
                      Text(
                        item.requester,
                        style: XfTokens.caption1.copyWith(
                          color: CupertinoColors.tertiaryLabel
                              .resolveFrom(context),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: XfTokens.space1 + 2,
                        ),
                        child: Text('·'),
                      ),
                      Text(
                        item.requestedAt,
                        style: XfTokens.caption1.copyWith(
                          color: CupertinoColors.tertiaryLabel
                              .resolveFrom(context),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: XfTokens.space2),
            Icon(
              CupertinoIcons.chevron_forward,
              size: 16,
              color: CupertinoColors.tertiaryLabel.resolveFrom(context),
            ),
          ],
        ),
      ),
    );
  }
}
