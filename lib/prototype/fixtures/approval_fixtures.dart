import 'package:xframe_mobile/prototype/fixtures/quote_fixtures.dart';

/// Approval-inbox fixtures: items that require the current user's decision.
class ApprovalFixtures {
  ApprovalFixtures._();

  static const List<ApprovalItem> pending = [
    ApprovalItem(
      id: 'A-9001',
      kind: ApprovalKind.quote,
      title: 'Q-1042 — MXN → USD',
      summary: 'Spread 92 bps (2 bps over policy)',
      requester: 'Lola Cruz',
      requestedAt: '14 min ago',
      severity: ApprovalSeverity.high,
      relatedQuoteId: 'Q-1042',
    ),
    ApprovalItem(
      id: 'A-9000',
      kind: ApprovalKind.toolCall,
      title: 'Agent: set_fx_spread',
      summary: 'Adjust PHP→USD spread from 76 → 70 bps',
      requester: 'xFRAME Agent',
      requestedAt: '38 min ago',
      severity: ApprovalSeverity.medium,
      relatedQuoteId: 'Q-1036',
    ),
    ApprovalItem(
      id: 'A-8997',
      kind: ApprovalKind.quote,
      title: 'Q-1041 — USD → MXN',
      summary: 'Spread 98 bps · awaiting FX desk',
      requester: 'Diego Reyes',
      requestedAt: '2 hr ago',
      severity: ApprovalSeverity.high,
      relatedQuoteId: 'Q-1041',
    ),
    ApprovalItem(
      id: 'A-8993',
      kind: ApprovalKind.policy,
      title: 'Policy exception · LATAM corridor',
      summary: 'Temporary +10 bps allowance through 5/24',
      requester: 'Finance Ops',
      requestedAt: 'Yesterday',
      severity: ApprovalSeverity.low,
      relatedQuoteId: null,
    ),
  ];

  static const List<ApprovalItem> resolved = [
    ApprovalItem(
      id: 'A-8990',
      kind: ApprovalKind.quote,
      title: 'Q-1038 — EUR → GBP',
      summary: 'Approved by you',
      requester: 'Hannah Chen',
      requestedAt: 'Yesterday · 4:50 PM',
      severity: ApprovalSeverity.low,
      relatedQuoteId: 'Q-1038',
      resolution: ApprovalResolution.approved,
    ),
    ApprovalItem(
      id: 'A-8987',
      kind: ApprovalKind.quote,
      title: 'Q-1036 — PHP → USD',
      summary: 'Approved by you',
      requester: 'Ravi Iyer',
      requestedAt: 'Yesterday · 9:35 AM',
      severity: ApprovalSeverity.low,
      relatedQuoteId: 'Q-1036',
      resolution: ApprovalResolution.approved,
    ),
    ApprovalItem(
      id: 'A-8981',
      kind: ApprovalKind.toolCall,
      title: 'Agent: void_quote',
      summary: 'Rejected — outside scope',
      requester: 'xFRAME Agent',
      requestedAt: 'Mon · 4:02 PM',
      severity: ApprovalSeverity.medium,
      relatedQuoteId: null,
      resolution: ApprovalResolution.rejected,
    ),
  ];

  static QuoteFixture? quoteForApproval(ApprovalItem item) {
    if (item.relatedQuoteId == null) return null;
    return QuoteFixtures.byId(item.relatedQuoteId!);
  }
}

enum ApprovalKind { quote, toolCall, policy }

enum ApprovalSeverity { low, medium, high }

enum ApprovalResolution { approved, rejected }

class ApprovalItem {
  const ApprovalItem({
    required this.id,
    required this.kind,
    required this.title,
    required this.summary,
    required this.requester,
    required this.requestedAt,
    required this.severity,
    required this.relatedQuoteId,
    this.resolution,
  });

  final String id;
  final ApprovalKind kind;
  final String title;
  final String summary;
  final String requester;
  final String requestedAt;
  final ApprovalSeverity severity;
  final String? relatedQuoteId;
  final ApprovalResolution? resolution;
}
