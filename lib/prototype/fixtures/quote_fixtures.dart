/// Quote browse + detail fixtures for the prototype.
class QuoteFixtures {
  QuoteFixtures._();

  static const List<QuoteFixture> all = [
    QuoteFixture(
      id: 'Q-1042',
      corridor: 'MXN → USD',
      amount: 'MXN 250,000',
      amountUsd: 'USD 14,425.00',
      midRate: '0.0582',
      spreadBps: 92,
      allInRate: '0.0577',
      fee: 'USD 2.50',
      partner: 'Acme Remit · Tier 2',
      submittedBy: 'Lola Cruz',
      submittedAt: 'Today · 2:14 PM',
      policyMaxBps: 90,
      status: QuoteStatus.pending,
    ),
    QuoteFixture(
      id: 'Q-1041',
      corridor: 'USD → MXN',
      amount: 'USD 50,000',
      amountUsd: 'USD 50,000.00',
      midRate: '17.18',
      spreadBps: 98,
      allInRate: '17.0114',
      fee: 'USD 4.00',
      partner: 'Pago Express · Tier 3',
      submittedBy: 'Diego Reyes',
      submittedAt: 'Today · 11:02 AM',
      policyMaxBps: 90,
      status: QuoteStatus.review,
    ),
    QuoteFixture(
      id: 'Q-1038',
      corridor: 'EUR → GBP',
      amount: 'EUR 18,000',
      amountUsd: 'USD 19,512.00',
      midRate: '0.8425',
      spreadBps: 64,
      allInRate: '0.8371',
      fee: 'GBP 1.20',
      partner: 'Continental FX · Tier 1',
      submittedBy: 'Hannah Chen',
      submittedAt: 'Yesterday · 4:48 PM',
      policyMaxBps: 90,
      status: QuoteStatus.approved,
    ),
    QuoteFixture(
      id: 'Q-1036',
      corridor: 'PHP → USD',
      amount: 'PHP 1,200,000',
      amountUsd: 'USD 21,210.00',
      midRate: '0.01768',
      spreadBps: 76,
      allInRate: '0.01754',
      fee: 'USD 1.80',
      partner: 'Manila Direct · Tier 2',
      submittedBy: 'Ravi Iyer',
      submittedAt: 'Yesterday · 9:31 AM',
      policyMaxBps: 90,
      status: QuoteStatus.approved,
    ),
    QuoteFixture(
      id: 'Q-1031',
      corridor: 'CAD → USD',
      amount: 'CAD 75,000',
      amountUsd: 'USD 54,820.00',
      midRate: '0.7312',
      spreadBps: 58,
      allInRate: '0.7270',
      fee: 'USD 2.00',
      partner: 'Northstar Exchange · Tier 1',
      submittedBy: 'Maya Patel',
      submittedAt: 'Mon · 5:12 PM',
      policyMaxBps: 90,
      status: QuoteStatus.approved,
    ),
  ];

  static QuoteFixture byId(String id) =>
      all.firstWhere((q) => q.id == id, orElse: () => all.first);
}

enum QuoteStatus { pending, approved, rejected, review }

class QuoteFixture {
  const QuoteFixture({
    required this.id,
    required this.corridor,
    required this.amount,
    required this.amountUsd,
    required this.midRate,
    required this.spreadBps,
    required this.allInRate,
    required this.fee,
    required this.partner,
    required this.submittedBy,
    required this.submittedAt,
    required this.policyMaxBps,
    required this.status,
  });

  final String id;
  final String corridor;
  final String amount;
  final String amountUsd;
  final String midRate;
  final int spreadBps;
  final String allInRate;
  final String fee;
  final String partner;
  final String submittedBy;
  final String submittedAt;
  final int policyMaxBps;
  final QuoteStatus status;

  bool get isOverPolicy => spreadBps > policyMaxBps;
}
