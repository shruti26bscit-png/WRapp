import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class WaveguardLogo extends StatelessWidget {
  const WaveguardLogo({
    super.key,
    this.size = 64,
    this.showBadgeBackground = true,
  });

  final double size;
  final bool showBadgeBackground;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _WaveguardLogoPainter(showBadgeBackground: showBadgeBackground),
      ),
    );
  }
}

class _WaveguardLogoPainter extends CustomPainter {
  const _WaveguardLogoPainter({required this.showBadgeBackground});

  final bool showBadgeBackground;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    if (showBadgeBackground) {
      final badgeRect = Rect.fromLTWH(0, 0, w, h);
      final badgePaint = Paint()
        ..shader = const LinearGradient(
          colors: [AppTheme.oceanBlue, AppTheme.navyBlue],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ).createShader(badgeRect);
      canvas.drawRRect(
        RRect.fromRectAndRadius(badgeRect, Radius.circular(w * 0.26)),
        badgePaint,
      );
    }

    // Shield silhouette
    final shield = Path()
      ..moveTo(w * 0.50, h * 0.14)
      ..lineTo(w * 0.80, h * 0.25)
      ..quadraticBezierTo(w * 0.80, h * 0.62, w * 0.50, h * 0.86)
      ..quadraticBezierTo(w * 0.20, h * 0.62, w * 0.20, h * 0.25)
      ..close();

    final shieldFill = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF0096C7), AppTheme.navyBlue],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(w * 0.2, h * 0.14, w * 0.6, h * 0.72));
    canvas.drawPath(shield, shieldFill);

    final shieldBorder = Paint()
      ..color = AppTheme.surfaceWhite.withValues(alpha: 0.9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.032
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(shield, shieldBorder);

    canvas.save();
    canvas.clipPath(shield);

    // Back wave (turquoise)
    final backWave = Path()
      ..moveTo(w * 0.12, h * 0.56)
      ..cubicTo(w * 0.28, h * 0.40, w * 0.44, h * 0.44, w * 0.56, h * 0.54)
      ..cubicTo(w * 0.68, h * 0.64, w * 0.78, h * 0.52, w * 0.90, h * 0.46)
      ..lineTo(w * 0.90, h * 0.90)
      ..lineTo(w * 0.12, h * 0.90)
      ..close();
    canvas.drawPath(backWave, Paint()..color = AppTheme.turquoise);

    // Front wave crest (white highlight)
    final frontWave = Path()
      ..moveTo(w * 0.14, h * 0.68)
      ..cubicTo(w * 0.30, h * 0.52, w * 0.48, h * 0.60, w * 0.62, h * 0.68)
      ..cubicTo(w * 0.72, h * 0.73, w * 0.80, h * 0.64, w * 0.88, h * 0.60)
      ..lineTo(w * 0.88, h * 0.92)
      ..lineTo(w * 0.14, h * 0.92)
      ..close();
    canvas.drawPath(
      frontWave,
      Paint()..color = AppTheme.surfaceWhite.withValues(alpha: 0.92),
    );

    // Lower deep ocean wave
    final deepWave = Path()
      ..moveTo(w * 0.14, h * 0.75)
      ..quadraticBezierTo(w * 0.38, h * 0.64, w * 0.56, h * 0.74)
      ..quadraticBezierTo(w * 0.72, h * 0.82, w * 0.88, h * 0.70)
      ..lineTo(w * 0.88, h * 0.94)
      ..lineTo(w * 0.14, h * 0.94)
      ..close();
    canvas.drawPath(deepWave, Paint()..color = AppTheme.oceanBlue);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _WaveguardLogoPainter oldDelegate) =>
      oldDelegate.showBadgeBackground != showBadgeBackground;
}
