import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:xframe_mobile/ui/components/xf_button.dart';
import 'package:xframe_mobile/ui/components/xf_grid_background.dart';
import 'package:xframe_mobile/ui/components/xf_status_badge.dart';
import 'package:xframe_mobile/ui/components/xf_wordmark.dart';
import 'package:xframe_mobile/ui/tokens.dart';

/// "Create pricing request" in-chat guided flow.
/// Renders as a chat thread with an inline step card the user advances
/// through. Each step is one focused input.
class PricingRequestFlowScreen extends StatefulWidget {
  const PricingRequestFlowScreen({super.key});

  @override
  State<PricingRequestFlowScreen> createState() =>
      _PricingRequestFlowScreenState();
}

class _PricingRequestFlowScreenState extends State<PricingRequestFlowScreen> {
  int _step = 0;
  String _corridor = 'EUR → USD';
  String _amount = '50,000';
  String _partner = 'Continental FX · Tier 1';
  bool _submitted = false;

  static const _stepTitles = [
    'Which corridor?',
    'How much?',
    'Which partner?',
    'Review & submit',
  ];

  void _advance() {
    HapticFeedback.lightImpact();
    if (_step < _stepTitles.length - 1) {
      setState(() => _step += 1);
    } else {
      setState(() => _submitted = true);
    }
  }

  void _back() {
    if (_step == 0) {
      Navigator.of(context).maybePop();
      return;
    }
    setState(() => _step -= 1);
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: XfGridBackground(
        child: SafeArea(
          child: Column(
            children: [
              _TopBar(onClose: () => Navigator.of(context).maybePop()),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(
                    XfTokens.space4,
                    XfTokens.space3,
                    XfTokens.space4,
                    XfTokens.space5,
                  ),
                  children: [
                    const _UserBubble(
                      text: 'I need a pricing request for EUR to USD.',
                    ),
                    const SizedBox(height: XfTokens.space3),
                    const _AgentBubble(
                      text:
                          'I can help you set up that pricing request. Let’s start by confirming the currency corridor.',
                    ),
                    if (!_submitted) ...[
                      const SizedBox(height: XfTokens.space4),
                      _StepCard(
                        stepIndex: _step,
                        totalSteps: _stepTitles.length,
                        title: _stepTitles[_step],
                        onBack: _back,
                        onContinue: _advance,
                        isFinal: _step == _stepTitles.length - 1,
                        child: _stepBody(),
                      ),
                    ] else ...[
                      const SizedBox(height: XfTokens.space4),
                      const _AgentBubble(
                        text:
                            'Submitted Q-1042 — sent to Approvals. I’ll let you know when it’s reviewed.',
                      ),
                      const SizedBox(height: XfTokens.space3),
                      _ResultCard(
                        corridor: _corridor,
                        amount: _amount,
                        partner: _partner,
                        onAnother: () => setState(() {
                          _step = 0;
                          _submitted = false;
                        }),
                      ),
                    ],
                  ],
                ),
              ),
              const _ChatComposeStub(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _stepBody() {
    switch (_step) {
      case 0:
        return _CorridorStep(
          value: _corridor,
          onChanged: (v) => setState(() => _corridor = v),
        );
      case 1:
        return _AmountStep(
          value: _amount,
          corridor: _corridor,
          onChanged: (v) => setState(() => _amount = v),
        );
      case 2:
        return _PartnerStep(
          value: _partner,
          onChanged: (v) => setState(() => _partner = v),
        );
      default:
        return _ReviewStep(
          corridor: _corridor,
          amount: _amount,
          partner: _partner,
        );
    }
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.onClose});

  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        XfTokens.space3,
        XfTokens.space2,
        XfTokens.space3,
        0,
      ),
      child: Row(
        children: [
          CupertinoButton(
            padding: EdgeInsets.zero,
            minSize: 44,
            onPressed: onClose,
            child: Icon(
              CupertinoIcons.line_horizontal_3,
              size: 22,
              color: XfTokens.structural.resolveFrom(context),
            ),
          ),
          const SizedBox(width: XfTokens.space2),
          const XfWordmark(),
          const Spacer(),
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: XfTokens.surfaceMuted.resolveFrom(context),
              shape: BoxShape.circle,
              border: Border.all(
                color: XfTokens.hairlineColor.resolveFrom(context),
              ),
            ),
            alignment: Alignment.center,
            child: Icon(
              CupertinoIcons.person_fill,
              size: 16,
              color: XfTokens.secondaryGrey.resolveFrom(context),
            ),
          ),
        ],
      ),
    );
  }
}

class _UserBubble extends StatelessWidget {
  const _UserBubble({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.78,
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: XfTokens.space3 + 2,
            vertical: XfTokens.space2 + 2,
          ),
          decoration: BoxDecoration(
            color: XfTokens.surfaceMuted.resolveFrom(context),
            borderRadius: BorderRadius.circular(XfTokens.radiusLg),
            border: Border.all(
              color: XfTokens.hairlineColor.resolveFrom(context),
            ),
          ),
          child: Text(
            text,
            style: XfTokens.body.copyWith(
              color: XfTokens.structural.resolveFrom(context),
            ),
          ),
        ),
      ),
    );
  }
}

class _AgentBubble extends StatelessWidget {
  const _AgentBubble({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final brand = XfTokens.brandPrimary.resolveFrom(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 32,
          height: 32,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: brand.withOpacity(0.10),
            borderRadius: BorderRadius.circular(XfTokens.radiusFull),
          ),
          child: Icon(CupertinoIcons.bag_fill, size: 16, color: brand),
        ),
        const SizedBox(width: XfTokens.space2 + 2),
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: XfTokens.space3 + 2,
              vertical: XfTokens.space2 + 2,
            ),
            decoration: BoxDecoration(
              color: XfTokens.surface.resolveFrom(context),
              borderRadius: BorderRadius.circular(XfTokens.radiusLg),
              border: Border.all(
                color: XfTokens.hairlineColor.resolveFrom(context),
              ),
            ),
            child: Text(
              text,
              style: XfTokens.body.copyWith(
                color: XfTokens.structural.resolveFrom(context),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _StepCard extends StatelessWidget {
  const _StepCard({
    required this.stepIndex,
    required this.totalSteps,
    required this.title,
    required this.onBack,
    required this.onContinue,
    required this.isFinal,
    required this.child,
  });

  final int stepIndex;
  final int totalSteps;
  final String title;
  final VoidCallback onBack;
  final VoidCallback onContinue;
  final bool isFinal;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final brand = XfTokens.brandPrimary.resolveFrom(context);
    final structural = XfTokens.structural.resolveFrom(context);
    final secondary = XfTokens.secondaryGrey.resolveFrom(context);

    return Container(
      decoration: BoxDecoration(
        color: XfTokens.surface.resolveFrom(context),
        borderRadius: BorderRadius.circular(XfTokens.radiusLg),
        border: Border(
          left: BorderSide(color: brand, width: XfTokens.borderRule),
          top: BorderSide(
              color: XfTokens.hairlineColor.resolveFrom(context),
              width: XfTokens.border),
          right: BorderSide(
              color: XfTokens.hairlineColor.resolveFrom(context),
              width: XfTokens.border),
          bottom: BorderSide(
              color: XfTokens.hairlineColor.resolveFrom(context),
              width: XfTokens.border),
        ),
      ),
      padding: const EdgeInsets.all(XfTokens.space4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'STEP ${stepIndex + 1} OF $totalSteps · PRICING REQUEST',
                  style: XfTokens.eyebrow.copyWith(color: secondary),
                ),
              ),
              Row(
                children: List.generate(totalSteps, (i) {
                  final active = i == stepIndex;
                  return Container(
                    width: active ? 14 : 6,
                    height: 6,
                    margin: const EdgeInsets.only(left: 4),
                    decoration: BoxDecoration(
                      color: active
                          ? brand
                          : XfTokens.hairlineColor.resolveFrom(context),
                      borderRadius:
                          BorderRadius.circular(XfTokens.radiusFull),
                    ),
                  );
                }),
              ),
            ],
          ),
          const SizedBox(height: XfTokens.space2),
          Text(
            title,
            style: XfTokens.title3.copyWith(color: structural),
          ),
          const SizedBox(height: XfTokens.space3),
          child,
          const SizedBox(height: XfTokens.space4),
          Row(
            children: [
              CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: onBack,
                child: Text(
                  'Back',
                  style: XfTokens.headline.copyWith(color: structural),
                ),
              ),
              const Spacer(),
              XfButton(
                label: isFinal ? 'Submit' : 'Continue',
                icon: isFinal ? CupertinoIcons.paperplane_fill : null,
                trailingIcon: isFinal ? null : CupertinoIcons.arrow_right,
                onPressed: onContinue,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ---------- Steps ----------

class _CorridorStep extends StatelessWidget {
  const _CorridorStep({required this.value, required this.onChanged});

  final String value;
  final ValueChanged<String> onChanged;

  static const _corridors = [
    ('€', '\$', 'EUR → USD'),
    ('£', '€', 'GBP → EUR'),
    ('₱', '\$', 'PHP → USD'),
    ('\$', '🇲🇽', 'USD → MXN'),
  ];

  @override
  Widget build(BuildContext context) {
    final brand = XfTokens.brandPrimary.resolveFrom(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: XfTokens.space3),
          height: 40,
          decoration: BoxDecoration(
            color: XfTokens.surfaceMuted.resolveFrom(context),
            borderRadius: BorderRadius.circular(XfTokens.radiusMd),
            border: Border.all(
              color: XfTokens.hairlineColor.resolveFrom(context),
            ),
          ),
          child: Row(
            children: [
              Icon(
                CupertinoIcons.search,
                size: 16,
                color: XfTokens.secondaryGrey.resolveFrom(context),
              ),
              const SizedBox(width: XfTokens.space2),
              Text(
                'Search currencies…',
                style: XfTokens.subhead.copyWith(
                  color: XfTokens.secondaryGrey.resolveFrom(context),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: XfTokens.space3),
        Text(
          'RECENT CORRIDORS',
          style: XfTokens.eyebrow.copyWith(
            color: XfTokens.secondaryGrey.resolveFrom(context),
          ),
        ),
        const SizedBox(height: XfTokens.space2),
        for (final c in _corridors)
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => onChanged(c.$3),
            child: Container(
              margin: const EdgeInsets.only(bottom: XfTokens.space2),
              padding: const EdgeInsets.symmetric(
                horizontal: XfTokens.space3,
                vertical: XfTokens.space2 + 2,
              ),
              decoration: BoxDecoration(
                color: value == c.$3
                    ? brand.withOpacity(0.06)
                    : XfTokens.surface.resolveFrom(context),
                borderRadius: BorderRadius.circular(XfTokens.radiusMd),
                border: Border.all(
                  color: value == c.$3
                      ? brand
                      : XfTokens.hairlineColor.resolveFrom(context),
                  width: value == c.$3 ? XfTokens.borderThick : XfTokens.border,
                ),
              ),
              child: Row(
                children: [
                  _Pip(text: c.$1),
                  const SizedBox(width: XfTokens.space2),
                  Icon(
                    CupertinoIcons.arrow_right,
                    size: 12,
                    color: XfTokens.secondaryGrey.resolveFrom(context),
                  ),
                  const SizedBox(width: XfTokens.space2),
                  _Pip(text: c.$2),
                  const SizedBox(width: XfTokens.space3),
                  Text(
                    c.$3,
                    style: XfTokens.monoBody.copyWith(
                      color: XfTokens.structural.resolveFrom(context),
                      fontSize: 14,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    width: 18,
                    height: 18,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: value == c.$3
                            ? brand
                            : XfTokens.hairlineColor.resolveFrom(context),
                        width: 2,
                      ),
                    ),
                    child: value == c.$3
                        ? Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: brand,
                              shape: BoxShape.circle,
                            ),
                          )
                        : null,
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _Pip extends StatelessWidget {
  const _Pip({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: XfTokens.surfaceMuted.resolveFrom(context),
        shape: BoxShape.circle,
        border: Border.all(
          color: XfTokens.hairlineColor.resolveFrom(context),
        ),
      ),
      child: Text(
        text,
        style: XfTokens.caption2.copyWith(
          color: XfTokens.structural.resolveFrom(context),
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _AmountStep extends StatelessWidget {
  const _AmountStep({
    required this.value,
    required this.corridor,
    required this.onChanged,
  });

  final String value;
  final String corridor;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final structural = XfTokens.structural.resolveFrom(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(XfTokens.space3 + 2),
          decoration: BoxDecoration(
            color: XfTokens.surfaceMuted.resolveFrom(context),
            borderRadius: BorderRadius.circular(XfTokens.radiusMd),
            border: Border.all(
              color: XfTokens.hairlineColor.resolveFrom(context),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                corridor.split(' ').first,
                style: XfTokens.monoBody.copyWith(color: structural),
              ),
              const SizedBox(width: XfTokens.space2),
              Expanded(
                child: Text(
                  value,
                  textAlign: TextAlign.right,
                  style: XfTokens.monoTitle.copyWith(color: structural),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: XfTokens.space2),
        Text(
          '≈ USD 54,160.00 at mid',
          style: XfTokens.monoCaption.copyWith(
            color: XfTokens.secondaryGrey.resolveFrom(context),
            fontSize: 13,
          ),
        ),
        const SizedBox(height: XfTokens.space3),
        Wrap(
          spacing: 8,
          children: [
            for (final amt in const ['10,000', '50,000', '100,000', '250,000'])
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => onChanged(amt),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: XfTokens.space3,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: value == amt
                        ? XfTokens.structural.resolveFrom(context)
                        : XfTokens.surfaceMuted.resolveFrom(context),
                    borderRadius:
                        BorderRadius.circular(XfTokens.radiusFull),
                    border: Border.all(
                      color: XfTokens.hairlineColor.resolveFrom(context),
                    ),
                  ),
                  child: Text(
                    amt,
                    style: XfTokens.monoCaption.copyWith(
                      color: value == amt
                          ? CupertinoColors.white
                          : structural,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _PartnerStep extends StatelessWidget {
  const _PartnerStep({required this.value, required this.onChanged});

  final String value;
  final ValueChanged<String> onChanged;

  static const _partners = [
    'Continental FX · Tier 1',
    'Pago Express · Tier 2',
    'Manila Direct · Tier 2',
    'Acme Remit · Tier 3',
  ];

  @override
  Widget build(BuildContext context) {
    final brand = XfTokens.brandPrimary.resolveFrom(context);
    final structural = XfTokens.structural.resolveFrom(context);
    return Column(
      children: [
        for (final p in _partners)
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => onChanged(p),
            child: Container(
              margin: const EdgeInsets.only(bottom: XfTokens.space2),
              padding: const EdgeInsets.symmetric(
                horizontal: XfTokens.space3,
                vertical: XfTokens.space2 + 2,
              ),
              decoration: BoxDecoration(
                color: value == p
                    ? brand.withOpacity(0.06)
                    : XfTokens.surface.resolveFrom(context),
                borderRadius: BorderRadius.circular(XfTokens.radiusMd),
                border: Border.all(
                  color: value == p
                      ? brand
                      : XfTokens.hairlineColor.resolveFrom(context),
                  width: value == p
                      ? XfTokens.borderThick
                      : XfTokens.border,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    CupertinoIcons.building_2_fill,
                    size: 18,
                    color: XfTokens.secondaryGrey.resolveFrom(context),
                  ),
                  const SizedBox(width: XfTokens.space3),
                  Expanded(
                    child: Text(
                      p,
                      style: XfTokens.subhead.copyWith(
                        color: structural,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  if (value == p)
                    Icon(CupertinoIcons.check_mark_circled_solid,
                        size: 18, color: brand),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _ReviewStep extends StatelessWidget {
  const _ReviewStep({
    required this.corridor,
    required this.amount,
    required this.partner,
  });

  final String corridor;
  final String amount;
  final String partner;

  @override
  Widget build(BuildContext context) {
    final structural = XfTokens.structural.resolveFrom(context);
    final secondary = XfTokens.secondaryGrey.resolveFrom(context);

    Widget row(String label, String value, {bool emphasize = false}) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: XfTokens.space1 + 2),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: XfTokens.subhead.copyWith(color: secondary),
              ),
            ),
            Text(
              value,
              style: (emphasize ? XfTokens.monoTitle : XfTokens.monoBody)
                  .copyWith(color: structural),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        row('Corridor', corridor),
        row('Amount', amount),
        row('Mid rate', '1.0832'),
        row('Spread', '64 bps'),
        row('Fee', 'USD 2.50'),
        Container(
          height: XfTokens.hairline,
          color: XfTokens.hairlineColor.resolveFrom(context),
        ),
        const SizedBox(height: XfTokens.space2),
        row('All-in rate', '1.0762', emphasize: true),
        const SizedBox(height: XfTokens.space2),
        row('Partner', partner),
        const SizedBox(height: XfTokens.space2),
        const XfStatusBadge(label: 'In policy', status: XfStatus.approved),
      ],
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({
    required this.corridor,
    required this.amount,
    required this.partner,
    required this.onAnother,
  });

  final String corridor;
  final String amount;
  final String partner;
  final VoidCallback onAnother;

  @override
  Widget build(BuildContext context) {
    final brand = XfTokens.brandPrimary.resolveFrom(context);
    final structural = XfTokens.structural.resolveFrom(context);
    return Container(
      padding: const EdgeInsets.all(XfTokens.space4),
      decoration: BoxDecoration(
        color: XfTokens.surface.resolveFrom(context),
        borderRadius: BorderRadius.circular(XfTokens.radiusLg),
        border: Border(
          left: BorderSide(
              color: XfTokens.approvalApproved.resolveFrom(context),
              width: XfTokens.borderRule),
          top: BorderSide(
              color: XfTokens.hairlineColor.resolveFrom(context),
              width: XfTokens.border),
          right: BorderSide(
              color: XfTokens.hairlineColor.resolveFrom(context),
              width: XfTokens.border),
          bottom: BorderSide(
              color: XfTokens.hairlineColor.resolveFrom(context),
              width: XfTokens.border),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const XfStatusBadge(
                label: 'Submitted',
                status: XfStatus.approved,
              ),
              const Spacer(),
              Text(
                'Q-1042',
                style: XfTokens.monoCaption.copyWith(
                  color: XfTokens.secondaryGrey.resolveFrom(context),
                ),
              ),
            ],
          ),
          const SizedBox(height: XfTokens.space2),
          Text(corridor, style: XfTokens.title3.copyWith(color: structural)),
          Text(
            '$amount · $partner',
            style: XfTokens.footnote.copyWith(
              color: XfTokens.secondaryGrey.resolveFrom(context),
            ),
          ),
          const SizedBox(height: XfTokens.space3),
          Row(
            children: [
              Expanded(
                child: XfButton(
                  label: 'View quote',
                  variant: XfButtonVariant.secondary,
                  onPressed: () => Navigator.of(context).maybePop(),
                ),
              ),
              const SizedBox(width: XfTokens.space2),
              Expanded(
                child: XfButton(
                  label: 'Another',
                  variant: XfButtonVariant.structural,
                  onPressed: onAnother,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ChatComposeStub extends StatelessWidget {
  const _ChatComposeStub();

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.viewPaddingOf(context).bottom;
    return Container(
      decoration: BoxDecoration(
        color: XfTokens.surface.resolveFrom(context),
        border: Border(
          top: BorderSide(
            color: XfTokens.hairlineColor.resolveFrom(context),
            width: XfTokens.border,
          ),
        ),
      ),
      padding: EdgeInsets.fromLTRB(
        XfTokens.space3,
        XfTokens.space2 + 2,
        XfTokens.space3,
        bottom + XfTokens.space2 + 2,
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 40,
              padding: const EdgeInsets.symmetric(
                horizontal: XfTokens.space3,
              ),
              alignment: Alignment.centerLeft,
              decoration: BoxDecoration(
                color: XfTokens.surfaceMuted.resolveFrom(context),
                borderRadius: BorderRadius.circular(XfTokens.radiusFull),
                border: Border.all(
                  color: XfTokens.hairlineColor.resolveFrom(context),
                ),
              ),
              child: Text(
                'Type a message or command…',
                style: XfTokens.subhead.copyWith(
                  color: XfTokens.secondaryGrey.resolveFrom(context),
                ),
              ),
            ),
          ),
          const SizedBox(width: XfTokens.space2),
          Container(
            width: 36,
            height: 36,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: XfTokens.surfaceMuted.resolveFrom(context),
              shape: BoxShape.circle,
              border: Border.all(
                color: XfTokens.hairlineColor.resolveFrom(context),
              ),
            ),
            child: Icon(
              CupertinoIcons.paperplane,
              size: 16,
              color: XfTokens.secondaryGrey.resolveFrom(context),
            ),
          ),
        ],
      ),
    );
  }
}
