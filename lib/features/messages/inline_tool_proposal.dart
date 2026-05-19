import 'package:flutter/cupertino.dart';
import 'package:xframe_mobile/features/tools/tool_approval_sheet.dart';
import 'package:xframe_mobile/ui/components/xf_status_badge.dart';
import 'package:xframe_mobile/ui/tokens.dart';

/// Inline card rendered between agent/user messages when the agent proposes
/// a tool call that requires human approval. Tapping opens the full
/// approval sheet.
class InlineToolProposal extends StatelessWidget {
  const InlineToolProposal({
    required this.toolName,
    required this.summary,
    required this.quoteId,
    required this.corridor,
    required this.spreadBps,
    super.key,
  });

  final String toolName;
  final String summary;
  final String quoteId;
  final String corridor;
  final int spreadBps;

  @override
  Widget build(BuildContext context) {
    final overPolicy = spreadBps > 90;
    final brand = XfTokens.brandPrimary.resolveFrom(context);

    return Align(
      alignment: Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.92,
        ),
        child: GestureDetector(
          onTap: () => showToolApprovalSheet(
            context,
            quoteId: quoteId,
            corridor: corridor,
            spreadBps: spreadBps,
          ),
          behavior: HitTestBehavior.opaque,
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: XfTokens.space2),
            padding: const EdgeInsets.all(XfTokens.space3 + 2),
            decoration: BoxDecoration(
              color: CupertinoColors.secondarySystemBackground
                  .resolveFrom(context),
              borderRadius: BorderRadius.circular(XfTokens.radiusLg),
              border: Border.all(
                color: brand.withOpacity(0.35),
                width: XfTokens.borderThick,
              ),
              boxShadow: XfTokens.shadowSm(context),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 28,
                      height: 28,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: brand.withOpacity(0.14),
                        borderRadius: BorderRadius.circular(XfTokens.radiusSm),
                      ),
                      child: Icon(
                        CupertinoIcons.wand_stars,
                        size: 14,
                        color: brand,
                      ),
                    ),
                    const SizedBox(width: XfTokens.space2),
                    Text(
                      'Agent wants approval',
                      style: XfTokens.footnote.copyWith(
                        color: brand,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.2,
                      ),
                    ),
                    const Spacer(),
                    XfStatusBadge(
                      label: overPolicy ? 'Exception' : 'In policy',
                      status: overPolicy
                          ? XfStatus.warning
                          : XfStatus.approved,
                      dense: true,
                    ),
                  ],
                ),
                const SizedBox(height: XfTokens.space2 + 2),
                Text(
                  toolName,
                  style: XfTokens.headline.copyWith(
                    color: CupertinoColors.label.resolveFrom(context),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  summary,
                  style: XfTokens.subhead.copyWith(
                    color:
                        CupertinoColors.secondaryLabel.resolveFrom(context),
                  ),
                ),
                const SizedBox(height: XfTokens.space3),
                Row(
                  children: [
                    Icon(
                      CupertinoIcons.chevron_right_circle,
                      size: 14,
                      color: brand,
                    ),
                    const SizedBox(width: XfTokens.space1 + 2),
                    Text(
                      'Tap to review · Approve / Edit / Reject',
                      style: XfTokens.footnote.copyWith(
                        color: brand,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
