import 'package:flutter/material.dart';
import '../theme/dawn_patrol_theme.dart';

/// The Verdict Orb -- the hero UI component.
/// A pulsing radial gradient communicating readiness verdict.
/// Full animation logic will be implemented in Story 2.1.
class VerdictOrb extends StatelessWidget {
  final double size;
  final Color glowColor;

  const VerdictOrb({
    super.key,
    this.size = 200.0,
    this.glowColor = DawnPatrolColors.primary,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _VerdictOrbPainter(glowColor: glowColor),
      ),
    );
  }
}

class _VerdictOrbPainter extends CustomPainter {
  final Color glowColor;

  _VerdictOrbPainter({required this.glowColor});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Outer glow
    final glowPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          glowColor.withValues(alpha: 0.6),
          glowColor.withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromCircle(center: center, radius: radius));
    canvas.drawCircle(center, radius, glowPaint);

    // Core orb
    final corePaint = Paint()
      ..shader = RadialGradient(
        colors: [
          glowColor,
          glowColor.withValues(alpha: 0.3),
        ],
      ).createShader(Rect.fromCircle(center: center, radius: radius * 0.6));
    canvas.drawCircle(center, radius * 0.6, corePaint);
  }

  @override
  bool shouldRepaint(covariant _VerdictOrbPainter oldDelegate) {
    return oldDelegate.glowColor != glowColor;
  }
}
