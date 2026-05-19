import 'package:flutter/cupertino.dart';
import 'package:xframe_mobile/ui/tokens.dart';

/// Status semantics for badges across approvals, quotes, attachments, etc.
enum XfStatus { pending, approved, rejected, review, warning, info, success }

/// Compact pill-shaped badge — tinted background, semantic color text.
class XfStatusBadge extends StatelessWidget {
  const XfStatusBadge({
    required this.label,
    required this.status,
    this.dense = false,
    super.key,
  });

  final String label;
  final XfStatus status;
  final bool dense;

  CupertinoDynamicColor get _color => switch (status) {
        XfStatus.pending => XfTokens.approvalPending,
        XfStatus.approved => XfTokens.approvalApproved,
        XfStatus.rejected => XfTokens.approvalRejected,
        XfStatus.review => XfTokens.warning,
        XfStatus.warning => XfTokens.warning,
        XfStatus.info => XfTokens.brandPrimary,
        XfStatus.success => XfTokens.approvalApproved,
      };

  @override
  Widget build(BuildContext context) {
    final color = _color.resolveFrom(context);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: dense ? XfTokens.space2 : XfTokens.space2 + 2,
        vertical: dense ? 2 : XfTokens.space1,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.14),
        borderRadius: BorderRadius.circular(XfTokens.radiusFull),
        border: Border.all(color: color.withOpacity(0.22)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: dense ? 4 : 6),
          Text(
            label,
            style: (dense ? XfTokens.caption2 : XfTokens.caption1).copyWith(
              color: color,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }
}
