import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

/// Simple bar chart widget matching Dashboard Utama weekly chart.
class BarChartWidget extends StatelessWidget {
  final List<double> heights; // 0.0 - 1.0
  final List<String> labels;
  final int? highlightIndex;

  const BarChartWidget({
    super.key,
    required this.heights,
    required this.labels,
    this.highlightIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 120,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(heights.length, (i) {
              final isHighlight = highlightIndex == i;
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: 300 + i * 80),
                    curve: Curves.easeOut,
                    height: 120 * heights[i],
                    decoration: BoxDecoration(
                      color: isHighlight
                          ? AppColors.primaryContainer
                          : AppColors.surfaceContainerHighest,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(99),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: labels
              .map((l) => Text(
                    l,
                    style: AppTextStyles.labelSm.copyWith(
                      fontSize: 9,
                      letterSpacing: 0.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ))
              .toList(),
        ),
      ],
    );
  }
}

/// Annual 12-month bar chart
class AnnualBarChartWidget extends StatelessWidget {
  final List<double> heights; // 0.0 - 1.0 for 12 months
  final List<String> labels;

  const AnnualBarChartWidget({
    super.key,
    required this.heights,
    required this.labels,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 160,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(heights.length, (i) {
              final isHighlight = heights[i] >= 0.85;
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: 200 + i * 50),
                    curve: Curves.easeOut,
                    height: 160 * heights[i],
                    decoration: BoxDecoration(
                      color: isHighlight
                          ? AppColors.primaryContainer
                          : AppColors.primary.withOpacity(0.2 + heights[i] * 0.4),
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(4),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: labels
              .map((l) => Text(
                    l,
                    style: AppTextStyles.labelSm.copyWith(
                      fontSize: 8,
                      fontWeight: FontWeight.w700,
                      color: AppColors.onSurface.withOpacity(0.4),
                    ),
                  ))
              .toList(),
        ),
      ],
    );
  }
}
