import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:xframe_mobile/auth/auth_controller.dart';
import 'package:xframe_mobile/auth/auth_state.dart';
import 'package:xframe_mobile/config/env.dart';
import 'package:xframe_mobile/config/prototype_config.dart';
import 'package:xframe_mobile/ui/components/xf_grid_background.dart';
import 'package:xframe_mobile/ui/components/xf_wordmark.dart';
import 'package:xframe_mobile/ui/tokens.dart';

/// Splash with a red sonar-pulse mark, wordmark fade-in, and a brief
/// hold before routing to the auth screen (or home if bypass is on).
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _mark;
  late final AnimationController _pulse;
  late final AnimationController _word;
  Timer? _exit;

  @override
  void initState() {
    super.initState();
    _mark = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 420),
    );
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();
    _word = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 520),
    );

    _mark.forward();
    Future.delayed(const Duration(milliseconds: 280), () {
      if (mounted) _word.forward();
    });

    _exit = Timer(const Duration(milliseconds: 1700), _goNext);
  }

  void _goNext() {
    if (!mounted) return;
    final auth = ref.read(authControllerProvider);
    final canSkip = Env.bypassAuth || PrototypeConfig.isEnabled;
    if (auth is AuthAuthenticated || auth is AuthRefreshing || canSkip) {
      context.go('/');
    } else {
      context.go('/login');
    }
  }

  @override
  void dispose() {
    _exit?.cancel();
    _mark.dispose();
    _pulse.dispose();
    _word.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: XfGridBackground(
        child: SafeArea(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _goNext,
            child: Column(
              children: [
                const Spacer(flex: 4),
                _MarkWithPulse(mark: _mark, pulse: _pulse),
                const SizedBox(height: XfTokens.space8),
                FadeTransition(
                  opacity: _word,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.3),
                      end: Offset.zero,
                    ).animate(CurvedAnimation(
                      parent: _word,
                      curve: XfTokens.motionEmphasized,
                    )),
                    child: const XfWordmark.hero(),
                  ),
                ),
                const SizedBox(height: XfTokens.space3),
                FadeTransition(
                  opacity: CurvedAnimation(
                    parent: _word,
                    curve: const Interval(0.4, 1.0),
                  ),
                  child: Text(
                    'Operations Copilot',
                    style: XfTokens.subhead.copyWith(
                      color: XfTokens.secondaryGrey.resolveFrom(context),
                      letterSpacing: 0.4,
                    ),
                  ),
                ),
                const Spacer(flex: 5),
                FadeTransition(
                  opacity: CurvedAnimation(
                    parent: _word,
                    curve: const Interval(0.6, 1.0),
                  ),
                  child: const CupertinoActivityIndicator(radius: 8),
                ),
                const SizedBox(height: XfTokens.space8),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MarkWithPulse extends StatelessWidget {
  const _MarkWithPulse({required this.mark, required this.pulse});

  final AnimationController mark;
  final AnimationController pulse;

  @override
  Widget build(BuildContext context) {
    final brand = XfTokens.brandPrimary.resolveFrom(context);
    return SizedBox(
      width: 200,
      height: 200,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: pulse,
            builder: (context, _) {
              final t = pulse.value;
              return Container(
                width: 80 + 120 * t,
                height: 80 + 120 * t,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: brand.withOpacity((1 - t) * 0.45),
                    width: 2,
                  ),
                ),
              );
            },
          ),
          AnimatedBuilder(
            animation: mark,
            builder: (context, _) {
              final t = Curves.elasticOut.transform(mark.value);
              final scale = 0.6 + 0.4 * t.clamp(0.0, 1.2);
              return Transform.scale(
                scale: scale.clamp(0.6, 1.0),
                child: Container(
                  width: 84,
                  height: 84,
                  decoration: BoxDecoration(
                    color: brand,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: const Icon(
                    CupertinoIcons.bolt_fill,
                    size: 38,
                    color: CupertinoColors.white,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
