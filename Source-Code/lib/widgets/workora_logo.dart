import 'package:flutter/material.dart';

/// Original vector Workora emblem combining a protective shield,
/// stylized "W" monogram, and fairness keystone accent.
class WorkoraLogo extends StatelessWidget {
  const WorkoraLogo({
    super.key,
    this.size = 72,
    this.semanticLabel = 'Workora logo',
  });

  final double size;
  final String semanticLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      image: true,
      label: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(painter: _WorkoraLogoPainter()),
      ),
    );
  }
}

class _WorkoraLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final bgRect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(w * 0.22),
    );
    final bgPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF1565C0), Color(0xFF0D47A1)],
      ).createShader(Offset.zero & size);
    canvas.drawRRect(bgRect, bgPaint);

    // Shield outline
    final shieldPath = Path()
      ..moveTo(w * 0.50, h * 0.15)
      ..lineTo(w * 0.77, h * 0.25)
      ..lineTo(w * 0.77, h * 0.48)
      ..cubicTo(w * 0.77, h * 0.65, w * 0.65, h * 0.78, w * 0.50, h * 0.85)
      ..cubicTo(w * 0.35, h * 0.78, w * 0.23, h * 0.65, w * 0.23, h * 0.48)
      ..lineTo(w * 0.23, h * 0.25)
      ..close();

    final shieldFill = Paint()..color = Colors.white.withValues(alpha: 0.14);
    final shieldStroke = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.028
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(shieldPath, shieldFill);
    canvas.drawPath(shieldPath, shieldStroke);

    // Stylized "W" monogram
    final monogramPath = Path()
      ..moveTo(w * 0.33, h * 0.37)
      ..lineTo(w * 0.40, h * 0.63)
      ..lineTo(w * 0.50, h * 0.44)
      ..lineTo(w * 0.60, h * 0.63)
      ..lineTo(w * 0.67, h * 0.37);

    final monogramPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.052
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(monogramPath, monogramPaint);

    // Accent keystone dot
    final dotPaint = Paint()..color = const Color(0xFF26A69A);
    canvas.drawCircle(Offset(w * 0.50, h * 0.305), w * 0.04, dotPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
