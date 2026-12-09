import 'package:flutter/material.dart';

import '../theme/omnime_colors.dart';

/// WibuDesu's animated W logogram, drawn natively to keep the splash lightweight.
class OmnimeLogogram extends StatelessWidget {
  const OmnimeLogogram({
    super.key,
    this.size = 64,
    this.strokeProgress = 0,
    this.fillProgress = 1,
    this.strokeWidth = 2.4,
  });

  final double size;
  final double strokeProgress;
  final double fillProgress;
  final double strokeWidth;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _WibuDesuLogogramPainter(
          strokeProgress: strokeProgress.clamp(0.0, 1.0),
          fillProgress: fillProgress.clamp(0.0, 1.0),
          strokeWidth: strokeWidth,
        ),
      ),
    );
  }
}

class _WibuDesuLogogramPainter extends CustomPainter {
  _WibuDesuLogogramPainter({
    required this.strokeProgress,
    required this.fillProgress,
    required this.strokeWidth,
  });

  final double strokeProgress;
  final double fillProgress;
  final double strokeWidth;

  static final Path _logoPath = Path()
    ..moveTo(8, 23)
    ..lineTo(22, 23)
    ..lineTo(31, 54)
    ..lineTo(41, 32)
    ..lineTo(51, 54)
    ..lineTo(60, 23)
    ..lineTo(74, 23)
    ..lineTo(57, 78)
    ..lineTo(44, 78)
    ..lineTo(41, 69)
    ..lineTo(38, 78)
    ..lineTo(25, 78)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 100;
    canvas.save();
    canvas.scale(scale, size.height / 100);

    final shader = const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF38BDF8), Color(0xFF6366F1)],
    ).createShader(const Rect.fromLTWH(0, 0, 100, 100));

    if (fillProgress > 0) {
      final paint = Paint()
        ..style = PaintingStyle.fill
        ..shader = shader
        ..colorFilter = fillProgress < 1
            ? ColorFilter.mode(
                Colors.white.withValues(alpha: fillProgress),
                BlendMode.modulate,
              )
            : null;
      canvas.drawPath(_logoPath, paint);
    }

    if (strokeProgress > 0 && fillProgress < 1) {
      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth / scale
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..shader = shader;
      for (final metric in _logoPath.computeMetrics()) {
        canvas.drawPath(
          metric.extractPath(0, metric.length * strokeProgress),
          paint,
        );
      }
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _WibuDesuLogogramPainter oldDelegate) {
    return oldDelegate.strokeProgress != strokeProgress ||
        oldDelegate.fillProgress != fillProgress ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
