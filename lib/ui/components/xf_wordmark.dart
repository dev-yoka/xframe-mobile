import 'package:flutter/cupertino.dart';
import 'package:xframe_mobile/ui/tokens.dart';

/// The official horizontal xFRAME wordmark rendered as text:
/// red "x" + black "FRAME". Use [XfWordmark] in nav bars, splash, login.
class XfWordmark extends StatelessWidget {
  const XfWordmark({
    this.size = 24,
    this.onInverse = false,
    this.semiBold = false,
    super.key,
  });

  /// Compact variant for top app bars.
  const XfWordmark.small({super.key})
      : size = 18,
        onInverse = false,
        semiBold = false;

  /// Hero variant for splash + auth header.
  const XfWordmark.hero({super.key})
      : size = 56,
        onInverse = false,
        semiBold = false;

  /// White variant for use on red surfaces.
  const XfWordmark.onInverse({this.size = 24, super.key})
      : onInverse = true,
        semiBold = false;

  final double size;
  final bool onInverse;
  final bool semiBold;

  @override
  Widget build(BuildContext context) {
    final brand = XfTokens.brandPrimary.resolveFrom(context);
    final structural = onInverse
        ? CupertinoColors.white
        : XfTokens.structural.resolveFrom(context);
    final weight = semiBold ? FontWeight.w700 : FontWeight.w800;

    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: 'x',
            style: TextStyle(
              color: brand,
              fontSize: size,
              fontWeight: weight,
              letterSpacing: -1.0,
              height: 1.0,
            ),
          ),
          TextSpan(
            text: 'FRAME',
            style: TextStyle(
              color: structural,
              fontSize: size,
              fontWeight: weight,
              letterSpacing: -1.0,
              height: 1.0,
            ),
          ),
        ],
      ),
      textHeightBehavior: const TextHeightBehavior(
        applyHeightToFirstAscent: false,
        applyHeightToLastDescent: false,
      ),
    );
  }
}
