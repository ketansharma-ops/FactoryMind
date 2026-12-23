import 'package:flutter/material.dart';
import '../theme/fm_theme.dart';

/// Original geometric FactoryMind brand mark inspired by the EchoVerse 2026 PDF:
/// dark charcoal container with yellow sawtooth factory roof, twin smokestacks,
/// and dual control windows. Scales crisply from favicon size (24px) to hero (160px).
class FmBrandMark extends StatelessWidget {
  final double size;
  final bool inverted;

  const FmBrandMark({
    super.key,
    this.size = 36,
    this.inverted = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _BrandMarkPainter(inverted: inverted),
      ),
    );
  }
}

class _BrandMarkPainter extends CustomPainter {
  final bool inverted;
  _BrandMarkPainter({required this.inverted});

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 64.0;
    final bgColor = inverted ? FmColors.accent : FmColors.ink;
    final fgColor = inverted ? FmColors.ink : FmColors.accent;

    final bgRect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(6 * s),
    );
    canvas.drawRRect(bgRect, Paint()..color = bgColor);

    final stroke = Paint()
      ..color = fgColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = (3.4 * s).clamp(1.4, 8.0)
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;

    final fill = Paint()
      ..color = fgColor
      ..style = PaintingStyle.fill;

    // Smokestack caps
    canvas.drawLine(Offset(18 * s, 9 * s), Offset(26 * s, 9 * s), stroke);
    canvas.drawLine(Offset(29 * s, 9 * s), Offset(37 * s, 9 * s), stroke);

    // Twin smokestacks
    canvas.drawRect(Rect.fromLTWH(19 * s, 13 * s, 6 * s, 13 * s), stroke);
    canvas.drawRect(Rect.fromLTWH(30 * s, 13 * s, 6 * s, 13 * s), stroke);

    // Sawtooth industrial roof & chassis
    final path = Path()
      ..moveTo(11 * s, 50 * s)
      ..lineTo(11 * s, 29 * s)
      ..lineTo(23 * s, 36 * s)
      ..lineTo(23 * s, 29 * s)
      ..lineTo(35 * s, 36 * s)
      ..lineTo(35 * s, 29 * s)
      ..lineTo(47 * s, 36 * s)
      ..lineTo(47 * s, 19 * s)
      ..lineTo(54 * s, 19 * s)
      ..lineTo(54 * s, 50 * s)
      ..close();
    canvas.drawPath(path, stroke);

    // Twin precision windows
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromLTWH(20 * s, 40 * s, 6 * s, 6 * s), Radius.circular(1 * s)),
      fill,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromLTWH(32 * s, 40 * s, 6 * s, 6 * s), Radius.circular(1 * s)),
      fill,
    );
  }

  @override
  bool shouldRepaint(covariant _BrandMarkPainter oldDelegate) =>
      oldDelegate.inverted != inverted;
}
