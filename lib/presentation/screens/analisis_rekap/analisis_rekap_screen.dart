import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../widgets/donut_chart_widget.dart';

class AnalisisRekapScreen extends StatelessWidget {
  const AnalisisRekapScreen({super.key});

  // Mock data matching Stitch design
  static const _categories = [
    _Category('Makanan & Minuman', Icons.restaurant_outlined, AppColors.primary, 0.45, 6890000),
    _Category('Transportasi', Icons.directions_car_outlined, AppColors.primaryContainer, 0.25, 3840000),
    _Category('Hiburan', Icons.movie_outlined, AppColors.tertiary, 0.15, 2310000),
    _Category('Lainnya', Icons.more_horiz, AppColors.surfaceContainerHigh, 0.15, 2300000),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _buildHeader(context)),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 120),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Filter chips
                SizedBox(
                  height: 44,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: ['Januari', 'Februari', 'Maret', 'April']
                        .asMap()
                        .entries
                        .map((e) => _FilterChip(
                              label: e.value,
                              isSelected: e.key == 0,
                            ))
                        .toList(),
                  ),
                ),
                const SizedBox(height: 24),
                // Donut chart section
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLowest,
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.onSurface.withOpacity(0.05),
                        blurRadius: 24,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Komposisi Pengeluaran',
                                  style: AppTextStyles.headlineSm),
                              const SizedBox(height: 4),
                              Text('Januari 2024',
                                  style: AppTextStyles.labelMd),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceContainerHigh,
                              borderRadius: BorderRadius.circular(99),
                            ),
                            child: Text('2024',
                                style: AppTextStyles.labelMd.copyWith(
                                    fontWeight: FontWeight.w700)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 28),
                      Center(
                        child: DonutChartWidget(
                          centerLabel: 'Total Pengeluaran',
                          centerValue: 'Rp 15.34 jt',
                          badge: '↑ 8.2% MoM',
                        ),
                      ),
                      const SizedBox(height: 28),
                      // Legend
                      ..._categories.map((cat) => Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: _LegendItem(category: cat),
                          )),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                // Monthly summary table
                Text('Rekap Bulanan', style: AppTextStyles.headlineSm),
                const SizedBox(height: 16),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLowest,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    children: [
                      _MonthlySummaryRow(
                        month: 'Januari',
                        income: 15000000,
                        expense: 6580000,
                        isFirst: true,
                      ),
                      _MonthlySummaryRow(
                        month: 'Februari',
                        income: 15000000,
                        expense: 7200000,
                        isFirst: false,
                      ),
                      _MonthlySummaryRow(
                        month: 'Maret',
                        income: 17500000,
                        expense: 8100000,
                        isFirst: false,
                      ),
                      _MonthlySummaryRow(
                        month: 'April',
                        income: 15000000,
                        expense: 5200000,
                        isFirst: false,
                      ),
                    ],
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      color: AppColors.surface,
      padding: EdgeInsets.fromLTRB(
          20, MediaQuery.of(context).padding.top + 12, 20, 16),
      child: Row(
        children: [
          Expanded(
            child: Text('Analisis Rekap',
                style: AppTextStyles.headlineMd
                    .copyWith(color: AppColors.primary)),
          ),
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: AppColors.surfaceContainer,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.person_outline, size: 20),
          ),
        ],
      ),
    );
  }
}

class _Category {
  final String name;
  final IconData icon;
  final Color color;
  final double fraction;
  final double amount;

  const _Category(
      this.name, this.icon, this.color, this.fraction, this.amount);
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;

  const _FilterChip({required this.label, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary : AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(
        label,
        style: AppTextStyles.labelMd.copyWith(
          color: isSelected ? Colors.white : AppColors.onSurface,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final _Category category;

  const _LegendItem({required this.category});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: category.color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(child: Text(category.name, style: AppTextStyles.bodyMd)),
        Text(
          '${(category.fraction * 100).toInt()}%',
          style: AppTextStyles.bodyMd
              .copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(width: 12),
        Text(
          CurrencyFormatter.format(category.amount),
          style: AppTextStyles.bodyMd.copyWith(
              color: AppColors.onSurfaceVariant),
        ),
      ],
    );
  }
}

class _MonthlySummaryRow extends StatelessWidget {
  final String month;
  final double income;
  final double expense;
  final bool isFirst;

  const _MonthlySummaryRow({
    required this.month,
    required this.income,
    required this.expense,
    required this.isFirst,
  });

  @override
  Widget build(BuildContext context) {
    final cashflow = income - expense;
    return Column(
      children: [
        if (!isFirst)
          Divider(
            color: AppColors.surfaceContainer,
            height: 1,
            thickness: 1,
            indent: 20,
            endIndent: 20,
          ),
        Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(month, style: AppTextStyles.titleSm),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        Text(CurrencyFormatter.format(income),
                            style: AppTextStyles.labelSm.copyWith(
                                color: AppColors.primary)),
                        const Text(' · '),
                        Text(CurrencyFormatter.format(expense),
                            style: AppTextStyles.labelSm.copyWith(
                                color: AppColors.tertiary)),
                      ],
                    ),
                  ],
                ),
              ),
              Text(
                CurrencyFormatter.format(cashflow),
                style: AppTextStyles.headlineSm.copyWith(
                  color: cashflow >= 0
                      ? AppColors.primary
                      : AppColors.tertiary,
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
