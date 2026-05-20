import 'package:flutter/cupertino.dart';
import 'package:xframe_mobile/ui/tokens.dart';

/// Status semantics for badges across approvals, quotes, attachments, etc.
enum XfStatus { pending, approved, rejected, review, warning, info, success }

/// Operations-terminal status pill: light tint surface, 2px left rule
/// in the semantic color, bold uppercase label.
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

  CupertinoDynamicColor _color() => switch (status) {
        XfStatus.pending => XfTokens.warning,
        XfStatus.approved => XfTokens.approvalApproved,
        XfStatus.rejected => XfTokens.approvalRejected,
        XfStatus.review => XfTokens.warning,
        XfStatus.warning => XfTokens.warning,
        XfStatus.info => XfTokens.brandPrimary,
        XfStatus.success => XfTokens.approvalApproved,
      };

  @override
  Widget build(BuildContext context) {
    final color = _color().resolveFrom(context);
    final tintBg = color.withOpacity(0.10);

    return Container(
      padding: EdgeInsets.fromLTRB(
        dense ? 6 : XfTokens.space2,
        dense ? 3 : 5,
        dense ? 8 : XfTokens.space2 + 2,
        dense ? 3 : 5,
      ),
      decoration: BoxDecoration(
        color: tintBg,
        borderRadius: BorderRadius.circular(XfTokens.radiusXs),
        border: Border(
          left: BorderSide(color: color, width: 2),
        ),
      ),
      child: Text(
        label.toUpperCase(),
        style: (dense ? XfTokens.caption2 : XfTokens.caption1).copyWith(
          color: color,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.6,
        ),
      ),
    );
  }
}
