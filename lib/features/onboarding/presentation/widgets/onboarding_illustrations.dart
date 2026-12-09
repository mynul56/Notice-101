import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Gently floating 3D-styled illustrations matching the 4 onboarding stories.
class OnboardingIllustration extends StatelessWidget {
  const OnboardingIllustration({
    required this.slideIndex,
    required this.floatValue,
    super.key,
  });

  final int slideIndex;
  final double floatValue;

  @override
  Widget build(BuildContext context) {
    final dy = math.sin(floatValue * 2 * math.pi) * 8.0;
    final tilt = math.cos(floatValue * 2 * math.pi) * 0.03;

    return Transform.translate(
      offset: Offset(0, dy),
      child: Transform.rotate(
        angle: tilt,
        child: SizedBox(
          width: 260,
          height: 240,
          child: CustomPaint(
            painter: _OnboardingPainter(
              slideIndex: slideIndex,
              floatValue: floatValue,
            ),
          ),
        ),
      ),
    );
  }
}

class _OnboardingPainter extends CustomPainter {
  _OnboardingPainter({required this.slideIndex, required this.floatValue});

  final int slideIndex;
  final double floatValue;

  @override
  void paint(Canvas canvas, Size size) {
    switch (slideIndex) {
      case 0:
        _paintNoticeVessels(canvas, size);
      case 1:
        _paintPaperPlane(canvas, size);
      case 2:
        _paintGlobeAndCard(canvas, size);
      default:
        _paintBilingualPillars(canvas, size);
    }
  }

  void _paintNoticeVessels(Canvas canvas, Size size) {
    final specs = <({Offset pos, List<Color> colors})>[
      (
        pos: Offset(size.width * 0.26, size.height * 0.66),
        colors: const <Color>[Color(0xFFE56B55), Color(0xFF9C3221)],
      ),
      (
        pos: Offset(size.width * 0.50, size.height * 0.48),
        colors: const <Color>[Color(0xFFE3C9B4), Color(0xFF8C664A)],
      ),
      (
        pos: Offset(size.width * 0.74, size.height * 0.62),
        colors: const <Color>[Color(0xFF6DA89B), Color(0xFF2D5E55)],
      ),
    ];

    for (final spec in specs) {
      final rect = Rect.fromCenter(center: spec.pos, width: 54, height: 74);
      final rrect = RRect.fromRectAndRadius(rect, const Radius.circular(18));
      final paint = Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: spec.colors,
        ).createShader(rect);
      canvas.drawRRect(rrect, paint);

      // Glossy rim
      final rimPaint = Paint()
        ..color = Colors.white.withValues(alpha: 0.25)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(spec.pos.dx, spec.pos.dy - 26),
            width: 34,
            height: 10,
          ),
          const Radius.circular(6),
        ),
        rimPaint,
      );
    }

    // Floating badge coin above
    final coinY = size.height * 0.20 + math.sin(floatValue * 2 * math.pi) * 6;
    final coinCenter = Offset(size.width * 0.62, coinY);
    canvas.drawOval(
      Rect.fromCenter(center: coinCenter, width: 32, height: 18),
      Paint()
        ..shader =
            const LinearGradient(
              colors: <Color>[Color(0xFFF6D98C), Color(0xFFC48B28)],
            ).createShader(
              Rect.fromCenter(center: coinCenter, width: 32, height: 18),
            ),
    );
  }

  void _paintPaperPlane(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final upperWing = Path()
      ..moveTo(w * 0.14, h * 0.56)
      ..lineTo(w * 0.86, h * 0.24)
      ..lineTo(w * 0.50, h * 0.64)
      ..close();

    final lowerWing = Path()
      ..moveTo(w * 0.86, h * 0.24)
      ..lineTo(w * 0.72, h * 0.78)
      ..lineTo(w * 0.50, h * 0.64)
      ..close();

    final fold = Path()
      ..moveTo(w * 0.86, h * 0.24)
      ..lineTo(w * 0.44, h * 0.76)
      ..lineTo(w * 0.50, h * 0.64)
      ..close();

    canvas.drawPath(
      upperWing,
      Paint()
        ..shader = const LinearGradient(
          colors: <Color>[Color(0xFFF6D98C), Color(0xFFE09F5A)],
        ).createShader(Rect.fromLTWH(0, 0, w, h)),
    );
    canvas.drawPath(
      lowerWing,
      Paint()
        ..shader = const LinearGradient(
          colors: <Color>[Color(0xFFE3C9B4), Color(0xFF9E6B47)],
        ).createShader(Rect.fromLTWH(0, 0, w, h)),
    );
    canvas.drawPath(fold, Paint()..color = const Color(0xFF6B442A));
  }

  void _paintGlobeAndCard(Canvas canvas, Size size) {
    final center = Offset(size.width * 0.46, size.height * 0.48);
    final globeRect = Rect.fromCircle(center: center, radius: 74);

    canvas.drawCircle(
      center,
      74,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(-0.35, -0.35),
          colors: <Color>[
            Color(0xFF9AC9BE),
            Color(0xFF457369),
            Color(0xFF1D3631),
          ],
        ).createShader(globeRect),
    );

    // Floating notice card overlapping globe
    final cardRect = Rect.fromLTWH(
      size.width * 0.42,
      size.height * 0.34,
      128,
      82,
    );
    final cardRRect = RRect.fromRectAndRadius(
      cardRect,
      const Radius.circular(16),
    );
    canvas.drawRRect(
      cardRRect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[Color(0xFFF5E6D8), Color(0xFFD4B296)],
        ).createShader(cardRect),
    );

    // Card chip mark
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(cardRect.left + 14, cardRect.top + 32, 22, 16),
        const Radius.circular(4),
      ),
      Paint()..color = const Color(0xFF3A281E).withValues(alpha: 0.45),
    );
  }

  void _paintBilingualPillars(Canvas canvas, Size size) {
    final heights = <double>[72, 114, 92, 138];
    final palettes = <List<Color>>[
      const <Color>[Color(0xFFE58C7C), Color(0xFF8C3B2B)],
      const <Color>[Color(0xFFF3D58D), Color(0xFFB37B2B)],
      const <Color>[Color(0xFF9E82D9), Color(0xFF4B377D)],
      const <Color>[Color(0xFF87C5B8), Color(0xFF2D665B)],
    ];

    final startX = size.width * 0.16;
    const width = 34.0;
    const gap = 14.0;
    final baseline = size.height * 0.82;

    for (var i = 0; i < heights.length; i++) {
      final left = startX + i * (width + gap);
      final h = heights[i];
      final rect = Rect.fromLTWH(left, baseline - h, width, h);
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(14)),
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: palettes[i],
          ).createShader(rect),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _OnboardingPainter oldDelegate) =>
      oldDelegate.slideIndex != slideIndex ||
      oldDelegate.floatValue != floatValue;
}
