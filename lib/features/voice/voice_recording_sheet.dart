import 'dart:math' as math;

import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:xframe_mobile/ui/components/xf_button.dart';
import 'package:xframe_mobile/ui/tokens.dart';

/// Push-to-talk style voice recording sheet (prototype).
/// Animates a fake waveform and shows elapsed time; no audio is recorded.
Future<void> showVoiceRecordingSheet(BuildContext context) {
  HapticFeedback.mediumImpact();
  return showCupertinoModalPopup<void>(
    context: context,
    builder: (ctx) => const _VoiceSheet(),
  );
}

class _VoiceSheet extends StatefulWidget {
  const _VoiceSheet();

  @override
  State<_VoiceSheet> createState() => _VoiceSheetState();
}

class _VoiceSheetState extends State<_VoiceSheet>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  Duration _elapsed = Duration.zero;
  DateTime? _start;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 30),
    )..repeat();
    _start = DateTime.now();
    _ctrl.addListener(_tick);
  }

  void _tick() {
    if (_start == null) return;
    final next = DateTime.now().difference(_start!);
    if (next.inMilliseconds - _elapsed.inMilliseconds > 100) {
      setState(() => _elapsed = next);
    }
  }

  @override
  void dispose() {
    _ctrl
      ..removeListener(_tick)
      ..dispose();
    super.dispose();
  }

  String _formatElapsed() {
    final m = _elapsed.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = _elapsed.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPopupSurface(
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            XfTokens.space5,
            XfTokens.space3,
            XfTokens.space5,
            XfTokens.space3,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Container(
                  width: 38,
                  height: 4,
                  decoration: BoxDecoration(
                    color: CupertinoColors.separator.resolveFrom(context),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: XfTokens.space5),
              Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: CupertinoColors.systemRed.resolveFrom(context),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: XfTokens.space2),
                  Text(
                    'Recording',
                    style: XfTokens.headline.copyWith(
                      color: CupertinoColors.label.resolveFrom(context),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    _formatElapsed(),
                    style: XfTokens.monoBody.copyWith(
                      color: CupertinoColors.label.resolveFrom(context),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: XfTokens.space4),
              SizedBox(
                height: 72,
                child: AnimatedBuilder(
                  animation: _ctrl,
                  builder: (context, _) {
                    return CustomPaint(
                      painter: _WaveformPainter(
                        phase: _ctrl.value,
                        color: XfTokens.brandPrimary.resolveFrom(context),
                      ),
                      size: const Size.fromHeight(72),
                    );
                  },
                ),
              ),
              const SizedBox(height: XfTokens.space4),
              Text(
                'Slide off the mic to cancel · release to send',
                textAlign: TextAlign.center,
                style: XfTokens.footnote.copyWith(
                  color: CupertinoColors.secondaryLabel.resolveFrom(context),
                ),
              ),
              const SizedBox(height: XfTokens.space5),
              Row(
                children: [
                  Expanded(
                    child: XfButton(
                      label: 'Cancel',
                      variant: XfButtonVariant.secondary,
                      icon: CupertinoIcons.xmark,
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ),
                  const SizedBox(width: XfTokens.space3),
                  Expanded(
                    flex: 2,
                    child: XfButton(
                      label: 'Send',
                      icon: CupertinoIcons.arrow_up,
                      onPressed: () {
                        HapticFeedback.lightImpact();
                        Navigator.of(context).pop();
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: XfTokens.space2),
            ],
          ),
        ),
      ),
    );
  }
}

class _WaveformPainter extends CustomPainter {
  _WaveformPainter({required this.phase, required this.color});

  final double phase;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    const bars = 36;
    final spacing = size.width / bars;
    for (var i = 0; i < bars; i++) {
      final t = (i / bars + phase) * math.pi * 2;
      final amp = (math.sin(t) * 0.45 +
              math.sin(t * 2.3) * 0.3 +
              math.sin(t * 4.7) * 0.2)
          .abs();
      final h = (size.height * amp).clamp(4.0, size.height);
      final x = i * spacing + spacing / 2;
      canvas.drawLine(
        Offset(x, (size.height - h) / 2),
        Offset(x, (size.height + h) / 2),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _WaveformPainter old) =>
      old.phase != phase || old.color != color;
}
