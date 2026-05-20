import 'package:flutter/cupertino.dart';
import 'package:xframe_mobile/ui/tokens.dart';

/// Animated shimmer placeholder for skeleton loaders.
class XfSkeleton extends StatefulWidget {
  const XfSkeleton({
    this.height = 16,
    this.width = double.infinity,
    this.radius = XfTokens.radiusSm,
    super.key,
  });

  final double height;
  final double width;
  final double radius;

  @override
  State<XfSkeleton> createState() => _XfSkeletonState();
}

class _XfSkeletonState extends State<XfSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final base = CupertinoColors.tertiarySystemFill.resolveFrom(context);
    final highlight =
        CupertinoColors.quaternarySystemFill.resolveFrom(context);
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (context, _) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(widget.radius),
          child: Container(
            height: widget.height,
            width: widget.width,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment(-1 + 2 * _ctrl.value, 0),
                end: Alignment(1 + 2 * _ctrl.value, 0),
                colors: [base, highlight, base],
                stops: const [0.35, 0.5, 0.65],
              ),
            ),
          ),
        );
      },
    );
  }
}
