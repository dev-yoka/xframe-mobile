import 'package:flutter/cupertino.dart';
import 'package:xframe_mobile/ui/tokens.dart';

/// The persistent 20px light-grey grid that sits behind every xFRAME screen.
/// Wraps [child] and paints the grid into the canvas color underneath.
class XfGridBackground extends StatelessWidget {
  const XfGridBackground({
    required this.child,
    this.canvas,
    super.key,
  });

  final Widget child;

  /// Optional override for the underlying canvas color.
  final Color? canvas;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: canvas ?? XfTokens.canvas.resolveFrom(context),
      ),
      child: CustomPaint(
        painter: _GridPainter(
          line: XfTokens.gridLine.resolveFrom(context),
        ),
        child: child,
      ),
    );
  }
}

class _GridPainter extends CustomPainter {
  _GridPainter({required this.line});

  final Color line;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = line
      ..strokeWidth = 0.6
      ..isAntiAlias = false;

    const step = XfTokens.gridCell;
    for (double x = 0; x <= size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y <= size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _GridPainter old) => old.line != line;
}
