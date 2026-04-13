import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/dashboard_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../widgets/stat_card.dart';
import '../../widgets/bar_chart_widget.dart';
import '../onboarding/step1_tabungan_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DashboardProvider>().loadSummary();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Consumer<DashboardProvider>(
        builder: (context, provider, _) {
          return CustomScrollView(
            slivers: [
              // ── Header ──
              SliverToBoxAdapter(
                child: _buildHeader(context),
              ),
              // ── Content ──
              if (provider.isLoading)
                const SliverFillRemaining(
                  child: Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  ),
                )
              else if (provider.summary != null)
                SliverPadding(
                  padding:
                      const EdgeInsets.fromLTRB(20, 0, 20, 120),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      _buildNetWorthCard(provider),
                      const SizedBox(height: 16),
                      _buildIncomeExpenseRow(provider),
                      const SizedBox(height: 16),
                      _buildCashflowBanner(provider),
                      const SizedBox(height: 20),
                      _buildQuickActions(context),
                      const SizedBox(height: 24),
                      _buildMonthlyAnalysis(provider),
                    ]),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      color: AppColors.surface,
      padding: EdgeInsets.fromLTRB(
          20, MediaQuery.of(context).padding.top + 12, 20, 20),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Halo, Budi',
                  style: AppTextStyles.headlineMd.copyWith(
                    color: AppColors.primary,
                  ),
                ),
                Text(
                  'Selamat pagi, kelola asetmu hari ini.',
                  style: AppTextStyles.bodyMd.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: AppColors.surfaceContainer,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.person_outline,
                color: AppColors.primary, size: 24),
          ),
        ],
      ),
    );
  }

  Widget _buildNetWorthCard(DashboardProvider provider) {
    final s = provider.summary!;
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: AppColors.onSurface.withOpacity(0.06),
            blurRadius: 32,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Decorative orb
          Stack(
            children: [
              Positioned(
                top: -40,
                right: -40,
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: AppColors.primaryContainer.withOpacity(0.12),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'TOTAL NET WORTH',
                    style: AppTextStyles.labelSm.copyWith(
                      color: AppColors.onSurfaceVariant,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'Rp ',
                          style: AppTextStyles.headlineMd.copyWith(
                            fontWeight: FontWeight.w600,
                            fontSize: 22,
                          ),
                        ),
                        TextSpan(
                          text: '1.240.000',
                          style: AppTextStyles.displayLg,
                        ),
                        TextSpan(
                          text: '.000',
                          style: AppTextStyles.headlineMd,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          Divider(
              color: AppColors.surfaceContainer, height: 1, thickness: 1),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Total Asset',
                        style: AppTextStyles.labelSm.copyWith(
                            color: AppColors.onSurfaceVariant)),
                    const SizedBox(height: 4),
                    Text(
                      CurrencyFormatter.format(s.totalAssets),
                      style: AppTextStyles.headlineSm.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Total Liabilitas',
                        style: AppTextStyles.labelSm.copyWith(
                            color: AppColors.onSurfaceVariant)),
                    const SizedBox(height: 4),
                    Text(
                      CurrencyFormatter.format(s.totalLiabilities),
                      style: AppTextStyles.headlineSm.copyWith(
                        color: AppColors.tertiary,
                      ),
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

  Widget _buildIncomeExpenseRow(DashboardProvider provider) {
    final s = provider.summary!;
    return Row(
      children: [
        Expanded(
          child: StatCard(
            icon: Icons.trending_up,
            title: 'Pemasukan',
            value: CurrencyFormatter.format(s.monthlyIncome),
            subtitle: '+${s.incomeChangePercent.toInt()}% dari bulan lalu',
            iconBgColor: AppColors.primary.withOpacity(0.1),
            iconColor: AppColors.primary,
            valueColor: AppColors.primary,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: StatCard(
            icon: Icons.trending_down,
            title: 'Pengeluaran',
            value: CurrencyFormatter.format(s.monthlyExpense),
            subtitle: '${s.expenseBudgetPercent.toInt()}% dari budget bulanan',
            iconBgColor: AppColors.tertiary.withOpacity(0.1),
            iconColor: AppColors.tertiary,
            valueColor: AppColors.tertiary,
          ),
        ),
      ],
    );
  }

  Widget _buildCashflowBanner(DashboardProvider provider) {
    final s = provider.summary!;
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppColors.heroGradient,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Sisa Cashflow',
                  style: AppTextStyles.bodyMd.copyWith(
                    color: Colors.white.withOpacity(0.85),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  CurrencyFormatter.format(s.cashflow),
                  style: AppTextStyles.headlineMd.copyWith(
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              s.cashflowStatus,
              style: AppTextStyles.labelMd.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _QuickActionButton(
            icon: Icons.add,
            iconBg: AppColors.primaryContainer,
            iconColor: AppColors.onPrimaryContainer,
            label: '+ Tambah Transaksi',
            onTap: () {},
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _QuickActionButton(
            icon: Icons.bar_chart,
            iconBg: AppColors.surfaceContainerHigh,
            iconColor: AppColors.onSurface,
            label: 'Atur Keuangan',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => const Step1TabunganScreen()),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildMonthlyAnalysis(DashboardProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text('Analisis Bulanan', style: AppTextStyles.headlineSm),
            Text(
              'Lihat Detail',
              style: AppTextStyles.labelMd.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(24),
          ),
          child: BarChartWidget(
            heights: provider.weeklyChartHeights,
            labels: provider.weeklyChartLabels,
            highlightIndex: 2,
          ),
        ),
      ],
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String label;
  final VoidCallback onTap;

  const _QuickActionButton({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(24),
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
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
              child: Icon(icon, color: iconColor, size: 22),
            ),
            const SizedBox(height: 10),
            Text(
              label,
              style: AppTextStyles.labelMd.copyWith(
                color: AppColors.onSurface,
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
