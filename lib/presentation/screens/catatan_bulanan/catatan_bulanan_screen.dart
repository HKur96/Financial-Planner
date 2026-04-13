import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/monthly_summary_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../widgets/progress_bar_item.dart';

class CatatanBulananScreen extends StatefulWidget {
  const CatatanBulananScreen({super.key});

  @override
  State<CatatanBulananScreen> createState() => _CatatanBulananState();
}

class _CatatanBulananState extends State<CatatanBulananScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MonthlySummaryProvider>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Consumer<MonthlySummaryProvider>(
        builder: (context, provider, _) {
          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: _buildHeader(context),
              ),
              if (provider.isLoading)
                const SliverFillRemaining(
                  child: Center(
                      child: CircularProgressIndicator(
                          color: AppColors.primary)),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 120),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      // Summary bento grid
                      _buildSummaryGrid(provider),
                      const SizedBox(height: 20),
                      // Budget section
                      _buildBudgetSection(provider),
                      const SizedBox(height: 20),
                      // Transaction list
                      _buildTransactionList(provider),
                    ]),
                  ),
                ),
            ],
          );
        },
      ),
      floatingActionButton: _buildFAB(),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      color: AppColors.surface,
      padding: EdgeInsets.fromLTRB(
          20, MediaQuery.of(context).padding.top + 12, 20, 16),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {},
            child: const Icon(Icons.arrow_back, color: AppColors.primary),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              'Januari',
              style: AppTextStyles.headlineMd.copyWith(
                  color: AppColors.primary),
            ),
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

  Widget _buildSummaryGrid(MonthlySummaryProvider provider) {
    return Column(
      children: [
        // Cashflow hero card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            gradient: AppColors.heroGradient,
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.15),
                blurRadius: 32,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                right: -20,
                bottom: -20,
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.08),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Cashflow Bersih',
                      style: AppTextStyles.bodyMd.copyWith(
                          color: Colors.white.withOpacity(0.8))),
                  const SizedBox(height: 8),
                  Text(
                    CurrencyFormatter.format(provider.displayCashflow),
                    style: AppTextStyles.displayLg.copyWith(
                        color: Colors.white, fontSize: 40),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(99),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.trending_up,
                            color: Colors.white, size: 14),
                        const SizedBox(width: 4),
                        Text(
                          '+12% dari bulan lalu',
                          style: AppTextStyles.labelSm.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.arrow_downward,
                            color: AppColors.primaryFixedDim, size: 16),
                        const SizedBox(width: 6),
                        Text('PEMASUKAN',
                            style: AppTextStyles.labelSm.copyWith(
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.5,
                              color: AppColors.primaryFixedDim,
                            )),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      CurrencyFormatter.format(provider.displayIncome),
                      style: AppTextStyles.headlineSm,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.arrow_upward,
                            color: AppColors.tertiary, size: 16),
                        const SizedBox(width: 6),
                        Text('PENGELUARAN',
                            style: AppTextStyles.labelSm.copyWith(
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.5,
                              color: AppColors.tertiary,
                            )),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      CurrencyFormatter.format(provider.displayExpense),
                      style: AppTextStyles.headlineSm,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBudgetSection(MonthlySummaryProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Anggaran', style: AppTextStyles.headlineSm),
            Text('Lihat Semua',
                style: AppTextStyles.labelMd.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700,
                )),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            children: provider.budgetCategories
                .asMap()
                .entries
                .map((e) => Padding(
                      padding: EdgeInsets.only(
                          top: e.key == 0 ? 0 : 20),
                      child: ProgressBarItem(
                        icon: _categoryIcon(e.value.iconName),
                        iconBg: _categoryIconBg(e.value.colorType),
                        iconColor: _categoryIconFg(e.value.colorType),
                        label: e.value.name,
                        spentText: CurrencyFormatter.format(e.value.spent),
                        budgetText: CurrencyFormatter.format(e.value.budgeted),
                        progress: e.value.progress,
                        barColor: _categoryBarColor(e.value.colorType),
                      ),
                    ))
                .toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildTransactionList(MonthlySummaryProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Transaksi Terakhir', style: AppTextStyles.headlineSm),
        const SizedBox(height: 16),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(24),
          ),
          child: ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: provider.transactions.length,
            separatorBuilder: (_, __) => Divider(
              color: AppColors.surfaceContainerHigh.withOpacity(0.5),
              height: 1,
              indent: 20,
              endIndent: 20,
            ),
            itemBuilder: (context, i) {
              final tx = provider.transactions[i];
              return ListTile(
                contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20, vertical: 8),
                leading: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: tx.isIncome
                        ? AppColors.primary.withOpacity(0.1)
                        : AppColors.surfaceContainerHighest,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _txIcon(tx.iconName),
                    color: tx.isIncome
                        ? AppColors.primary
                        : AppColors.onSurface,
                    size: 22,
                  ),
                ),
                title: Text(tx.description,
                    style: AppTextStyles.bodyMd
                        .copyWith(fontWeight: FontWeight.w700)),
                subtitle: Text(
                  '${tx.date.day} Jan ${tx.date.year}',
                  style: AppTextStyles.labelSm,
                ),
                trailing: Text(
                  '${tx.isIncome ? '+' : '-'} ${CurrencyFormatter.format(tx.amount)}',
                  style: AppTextStyles.bodyMd.copyWith(
                    fontWeight: FontWeight.w700,
                    color: tx.isIncome
                        ? AppColors.primary
                        : AppColors.tertiary,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildFAB() {
    return Container(
      decoration: BoxDecoration(
        gradient: AppColors.heroGradient,
        borderRadius: BorderRadius.circular(99),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(99),
          onTap: () {},
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.add, color: Colors.white, size: 20),
                const SizedBox(width: 8),
                Text(
                  '+ TAMBAH TRANSAKSI',
                  style: AppTextStyles.labelMd.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  IconData _txIcon(String name) {
    switch (name) {
      case 'shopping_bag':
        return Icons.shopping_bag_outlined;
      case 'payments':
        return Icons.payments_outlined;
      case 'electric_bolt':
        return Icons.electric_bolt_outlined;
      case 'restaurant':
        return Icons.restaurant_outlined;
      case 'directions_car':
        return Icons.directions_car_outlined;
      default:
        return Icons.receipt_outlined;
    }
  }

  IconData _categoryIcon(String name) {
    switch (name) {
      case 'restaurant':
        return Icons.restaurant_outlined;
      case 'home':
        return Icons.home_outlined;
      case 'movie':
        return Icons.movie_outlined;
      default:
        return Icons.receipt_outlined;
    }
  }

  Color _categoryIconBg(String colorType) {
    switch (colorType) {
      case 'primary':
        return AppColors.secondaryContainer;
      case 'primaryContainer':
        return AppColors.surfaceContainerHighest;
      case 'tertiary':
        return AppColors.tertiaryFixed;
      default:
        return AppColors.surfaceContainerLow;
    }
  }

  Color _categoryIconFg(String colorType) {
    switch (colorType) {
      case 'primary':
        return AppColors.onSecondaryContainer;
      case 'primaryContainer':
        return AppColors.onSurfaceVariant;
      case 'tertiary':
        return AppColors.onTertiaryFixedVariant;
      default:
        return AppColors.onSurfaceVariant;
    }
  }

  Color _categoryBarColor(String colorType) {
    switch (colorType) {
      case 'primaryContainer':
        return AppColors.primaryContainer;
      case 'tertiary':
        return AppColors.tertiary;
      default:
        return AppColors.primary;
    }
  }
}
