import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

/// Donut chart for Analisis Rekap screen.
class DonutChartWidget extends StatelessWidget {
  final String centerLabel;
  final String centerValue;
  final String badge;

  const DonutChartWidget({
    super.key,
    required this.centerLabel,
    required this.centerValue,
    required this.badge,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 240,
      height: 240,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: const Size(240, 240),
            painter: _DonutPainter(),
          ),
          Container(
            width: 160,
            height: 160,
            decoration: const BoxDecoration(
              color: AppColors.surfaceContainerLowest,
              shape: BoxShape.circle,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  centerLabel,
                  style: AppTextStyles.labelMd,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 4),
                Text(
                  centerValue,
                  style: AppTextStyles.headlineSm.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppColors.secondaryContainer,
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Text(
                    badge,
                    style: AppTextStyles.labelSm.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DonutPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    const strokeWidth = 28.0;
    const startAngle = -math.pi / 2;

    final segments = [
      (0.45, AppColors.primary),
      (0.25, AppColors.primaryContainer),
      (0.15, AppColors.tertiary),
      (0.15, AppColors.surfaceContainer),
    ];

    double currentAngle = startAngle;
    for (final (fraction, color) in segments) {
      final sweepAngle = 2 * math.pi * fraction;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius - strokeWidth / 2),
        currentAngle + 0.02,
        sweepAngle - 0.04,
        false,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth
          ..strokeCap = StrokeCap.butt,
      );
      currentAngle += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
