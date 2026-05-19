import 'package:flutter/cupertino.dart';
import 'package:xframe_mobile/ui/components/xf_button.dart';
import 'package:xframe_mobile/ui/tokens.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({required this.onDone, super.key});

  final VoidCallback onDone;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _index = 0;

  static const _pages = [
    _OnboardingPage(
      icon: CupertinoIcons.sparkles,
      title: 'Meet your pricing agent',
      subtitle:
          'Ask about corridors, spreads, and approvals — in natural language.',
    ),
    _OnboardingPage(
      icon: CupertinoIcons.doc_text_fill,
      title: 'Quotes & approvals',
      subtitle:
          'Review submitted quotes, see policy checks, and approve on the go.',
    ),
    _OnboardingPage(
      icon: CupertinoIcons.shield_lefthalf_fill,
      title: 'Human in the loop',
      subtitle:
          'Sensitive tool calls always wait for your tap — with a full diff.',
    ),
  ];

  void _next() {
    if (_index < _pages.length - 1) {
      _controller.nextPage(
        duration: XfTokens.motionBase,
        curve: XfTokens.motionEmphasized,
      );
    } else {
      widget.onDone();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: CupertinoButton(
                onPressed: widget.onDone,
                child: Text(
                  _index == _pages.length - 1 ? '' : 'Skip',
                  style: XfTokens.subhead.copyWith(
                    color: CupertinoColors.secondaryLabel.resolveFrom(context),
                  ),
                ),
              ),
            ),
            Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: (i) => setState(() => _index = i),
                children: _pages,
              ),
            ),
            _Dots(count: _pages.length, index: _index),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                XfTokens.space5,
                XfTokens.space5,
                XfTokens.space5,
                XfTokens.space5,
              ),
              child: XfButton(
                label: _index == _pages.length - 1 ? 'Get started' : 'Continue',
                fullWidth: true,
                onPressed: _next,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingPage extends StatelessWidget {
  const _OnboardingPage({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: XfTokens.space6),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 160,
            height: 160,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  XfTokens.brand500.withOpacity(0.18),
                  XfTokens.brand500.withOpacity(0),
                ],
              ),
            ),
            child: Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: XfTokens.brandGradient(context),
                boxShadow: XfTokens.brandGlow(context),
              ),
              child: Icon(icon, size: 44, color: CupertinoColors.white),
            ),
          ),
          const SizedBox(height: XfTokens.space8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: XfTokens.title1.copyWith(
              color: CupertinoColors.label.resolveFrom(context),
            ),
          ),
          const SizedBox(height: XfTokens.space3),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: XfTokens.body.copyWith(
              color: CupertinoColors.secondaryLabel.resolveFrom(context),
            ),
          ),
        ],
      ),
    );
  }
}

class _Dots extends StatelessWidget {
  const _Dots({required this.count, required this.index});

  final int count;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (i) {
        final active = i == index;
        return AnimatedContainer(
          duration: XfTokens.motionFast,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: active ? 20 : 6,
          height: 6,
          decoration: BoxDecoration(
            color: active
                ? XfTokens.brandPrimary.resolveFrom(context)
                : CupertinoColors.tertiaryLabel.resolveFrom(context),
            borderRadius: BorderRadius.circular(XfTokens.radiusFull),
          ),
        );
      }),
    );
  }
}
