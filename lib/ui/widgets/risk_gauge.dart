import 'dart:math' as math;

import 'package:flutter/material.dart';

class RiskGauge extends StatelessWidget {
  const RiskGauge({
    super.key,
    required this.risk0to100,
    required this.label,
  });

  final double risk0to100;
  final String label;

  Color _colorFor(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    if (risk0to100 < 34) return scheme.tertiary;
    if (risk0to100 < 67) return scheme.primary;
    return scheme.error;
  }

  @override
  Widget build(BuildContext context) {
    final color = _colorFor(context);
    final value = (risk0to100 / 100).clamp(0.0, 1.0);

    return AspectRatio(
      aspectRatio: 1.35,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox.expand(
            child: CustomPaint(
              painter: _ArcPainter(
                background: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.6),
                foreground: color,
                value: value,
              ),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${risk0to100.toStringAsFixed(0)}%',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  'Risque $label',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(color: color, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ArcPainter extends CustomPainter {
  _ArcPainter({
    required this.background,
    required this.foreground,
    required this.value,
  });

  final Color background;
  final Color foreground;
  final double value;

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = size.shortestSide * 0.10;
    final rect = Rect.fromLTWH(stroke, stroke, size.width - stroke * 2, size.height - stroke * 2);

    final start = math.pi * 0.85;
    final sweepTotal = math.pi * 1.3;

    final bg = Paint()
      ..color = background
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = stroke;

    final fg = Paint()
      ..color = foreground
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = stroke;

    canvas.drawArc(rect, start, sweepTotal, false, bg);
    canvas.drawArc(rect, start, sweepTotal * value, false, fg);
  }

  @override
  bool shouldRepaint(covariant _ArcPainter oldDelegate) {
    return oldDelegate.value != value ||
        oldDelegate.background != background ||
        oldDelegate.foreground != foreground;
  }
}

