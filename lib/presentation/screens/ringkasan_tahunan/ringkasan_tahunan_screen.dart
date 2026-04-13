import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/annual_summary_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../widgets/bar_chart_widget.dart';

class RingkasanTahunanScreen extends StatefulWidget {
  const RingkasanTahunanScreen({super.key});

  @override
  State<RingkasanTahunanScreen> createState() => _RingkasanTahunanState();
}

class _RingkasanTahunanState extends State<RingkasanTahunanScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AnnualSummaryProvider>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Consumer<AnnualSummaryProvider>(
        builder: (context, provider, _) {
          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: _buildHeader(context, provider.selectedYear),
              ),
              if (provider.isLoading)
                const SliverFillRemaining(
                  child: Center(
                      child: CircularProgressIndicator(
                          color: AppColors.primary)),
                )
              else if (provider.summary != null)
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 120),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      _buildCashflowHeroCard(provider),
                      const SizedBox(height: 16),
                      _buildKpiRow(provider),
                      const SizedBox(height: 16),
                      _buildAssetGrowthCard(provider),
                      const SizedBox(height: 20),
                      Text('Tren Cashflow',
                          style: AppTextStyles.headlineSm),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: AnnualBarChartWidget(
                          heights: provider.summary!.monthlyTrend
                              .map((m) => m.normalizedHeight)
                              .toList(),
                          labels: provider.summary!.monthlyTrend
                              .map((m) => m.label)
                              .toList(),
                        ),
                      ),
                      const SizedBox(height: 20),
                      _buildInsightCard(provider),
                    ]),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context, int year) {
    return Container(
      color: AppColors.surface,
      padding: EdgeInsets.fromLTRB(
          20, MediaQuery.of(context).padding.top + 12, 20, 16),
      child: Row(
        children: [
          Expanded(
            child: Text('Ringkasan $year',
                style: AppTextStyles.headlineMd.copyWith(
                    color: AppColors.primary)),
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

  Widget _buildCashflowHeroCard(AnnualSummaryProvider provider) {
    final s = provider.summary!;
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        gradient: AppColors.heroGradient,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.25),
            blurRadius: 32,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Cashflow Surplus',
              style: AppTextStyles.bodyMd.copyWith(
                  color: Colors.white.withOpacity(0.8))),
          const SizedBox(height: 8),
          Text(
            CurrencyFormatter.format(s.cashflowSurplus),
            style: AppTextStyles.displayLg.copyWith(
                color: Colors.white, fontSize: 42),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(99),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.trending_up,
                        color: Colors.white, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      '+${s.cachflowChangePercent.toStringAsFixed(1)}% dari tahun lalu',
                      style: AppTextStyles.labelSm.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Total Pendapatan',
                        style: AppTextStyles.labelSm.copyWith(
                            color: Colors.white.withOpacity(0.7))),
                    const SizedBox(height: 4),
                    Text(
                      CurrencyFormatter.format(s.totalIncome),
                      style: AppTextStyles.headlineSm.copyWith(
                          color: Colors.white),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Total Pengeluaran',
                        style: AppTextStyles.labelSm.copyWith(
                            color: Colors.white.withOpacity(0.7))),
                    const SizedBox(height: 4),
                    Text(
                      CurrencyFormatter.format(s.totalExpense),
                      style: AppTextStyles.headlineSm.copyWith(
                          color: Colors.white),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildKpiRow(AnnualSummaryProvider provider) {
    final s = provider.summary!;
    return Row(
      children: [
        Expanded(
          child: _KpiCard(
            label: 'Saving Rate',
            value: '${s.savingRate.toStringAsFixed(1)}%',
            icon: Icons.savings_outlined,
            iconColor: AppColors.primary,
            bgColor: AppColors.surfaceContainerLow,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _KpiCard(
            label: 'Net Worth Growth',
            value: '+${s.netWorthGrowth.toInt()}%',
            icon: Icons.trending_up,
            iconColor: AppColors.secondary,
            bgColor: AppColors.surfaceContainerLow,
          ),
        ),
      ],
    );
  }

  Widget _buildAssetGrowthCard(AnnualSummaryProvider provider) {
    final s = provider.summary!;
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
            color: AppColors.outlineVariant.withOpacity(0.2), width: 1),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: const BoxDecoration(
              color: AppColors.secondaryContainer,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.account_balance_outlined,
                color: AppColors.onSecondaryContainer),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Pertumbuhan Aset',
                    style: AppTextStyles.labelMd),
                const SizedBox(height: 4),
                Text('+${s.assetGrowth.toInt()}% YoY',
                    style: AppTextStyles.headlineSm.copyWith(
                        color: AppColors.primary)),
              ],
            ),
          ),
          const Icon(Icons.chevron_right,
              color: AppColors.onSurfaceVariant),
        ],
      ),
    );
  }

  Widget _buildInsightCard(AnnualSummaryProvider provider) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.07),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.lightbulb_outline,
                color: Colors.white, size: 18),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Insight Tahunan',
                    style: AppTextStyles.titleSm.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                Text(
                  provider.summary!.insight,
                  style: AppTextStyles.bodyMd.copyWith(
                    color: AppColors.onSurface,
                    height: 1.6,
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

class _KpiCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color iconColor;
  final Color bgColor;

  const _KpiCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.iconColor,
    required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor, size: 24),
          const SizedBox(height: 12),
          Text(value,
              style: AppTextStyles.headlineMd.copyWith(color: iconColor)),
          const SizedBox(height: 4),
          Text(label, style: AppTextStyles.labelMd),
        ],
      ),
    );
  }
}
