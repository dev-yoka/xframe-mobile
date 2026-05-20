import 'package:flutter/cupertino.dart';
import 'package:xframe_mobile/ui/components/xf_button.dart';
import 'package:xframe_mobile/ui/components/xf_grid_background.dart';
import 'package:xframe_mobile/ui/components/xf_wordmark.dart';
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

  static const _pages = <_PageData>[
    _PageData(
      icon: CupertinoIcons.chart_bar_alt_fill,
      title: 'Your FX Operations Copilot',
      subtitle:
          'Intelligent pricing, instant approvals, and real-time liquidity insights in one place.',
    ),
    _PageData(
      icon: CupertinoIcons.wand_stars,
      title: 'Conversational, by design',
      subtitle:
          'Ask, quote, and approve from a single thread. The agent runs the workflow alongside you.',
    ),
    _PageData(
      icon: CupertinoIcons.checkmark_seal_fill,
      title: 'Auditable to the basis point',
      subtitle:
          'Every decision is captured. Policy checks, exceptions, and approvals — all traceable.',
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
    final brand = XfTokens.brandPrimary.resolveFrom(context);

    return CupertinoPageScaffold(
      child: XfGridBackground(
        child: SafeArea(
          child: Column(
            children: [
              _TopBar(onClose: widget.onDone),
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  onPageChanged: (i) => setState(() => _index = i),
                  itemCount: _pages.length,
                  itemBuilder: (context, i) => _Page(data: _pages[i]),
                ),
              ),
              _Dots(count: _pages.length, index: _index, color: brand),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  XfTokens.space5,
                  XfTokens.space6,
                  XfTokens.space5,
                  XfTokens.space2,
                ),
                child: XfButton(
                  label:
                      _index == _pages.length - 1 ? 'Get started' : 'Continue',
                  fullWidth: true,
                  onPressed: _next,
                ),
              ),
              CupertinoButton(
                onPressed: widget.onDone,
                child: Text(
                  'Skip',
                  style: XfTokens.headline.copyWith(color: brand),
                ),
              ),
              const SizedBox(height: XfTokens.space2),
            ],
          ),
        ),
      ),
    );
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
              CupertinoIcons.xmark,
              size: 22,
              color: XfTokens.structural.resolveFrom(context),
            ),
          ),
          const Spacer(),
          const XfWordmark(),
          const Spacer(),
          const SizedBox(width: 44),
        ],
      ),
    );
  }
}

class _PageData {
  const _PageData({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;
}

class _Page extends StatelessWidget {
  const _Page({required this.data});

  final _PageData data;

  @override
  Widget build(BuildContext context) {
    final brand = XfTokens.brandPrimary.resolveFrom(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: XfTokens.space6),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(),
          SizedBox(
            width: 220,
            height: 220,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: brand.withOpacity(0.06),
                  ),
                ),
                Container(
                  width: 160,
                  height: 160,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: brand.withOpacity(0.10),
                  ),
                ),
                Container(
                  width: 112,
                  height: 112,
                  decoration: BoxDecoration(
                    color: brand,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Icon(
                    data.icon,
                    size: 48,
                    color: CupertinoColors.white,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: XfTokens.space8),
          Text(
            data.title,
            textAlign: TextAlign.center,
            style: XfTokens.title1.copyWith(
              color: XfTokens.structural.resolveFrom(context),
            ),
          ),
          const SizedBox(height: XfTokens.space3),
          Text(
            data.subtitle,
            textAlign: TextAlign.center,
            style: XfTokens.body.copyWith(
              color: XfTokens.secondaryGrey.resolveFrom(context),
            ),
          ),
          const Spacer(flex: 2),
        ],
      ),
    );
  }
}

class _Dots extends StatelessWidget {
  const _Dots({
    required this.count,
    required this.index,
    required this.color,
  });

  final int count;
  final int index;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final inactive =
        XfTokens.hairlineColor.resolveFrom(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (i) {
        final active = i == index;
        return AnimatedContainer(
          duration: XfTokens.motionFast,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: active ? 28 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: active ? color : inactive,
            borderRadius: BorderRadius.circular(XfTokens.radiusFull),
          ),
        );
      }),
    );
  }
}
