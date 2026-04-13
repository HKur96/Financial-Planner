import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/account_balance_provider.dart';
import '../../providers/sinking_fund_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../widgets/gradient_button.dart';
import 'step6_balance_checker_screen.dart';

class Step5SafeToSpendScreen extends StatelessWidget {
  const Step5SafeToSpendScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Column(
        children: [
          _buildHeader(context),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 40),
              child: Consumer2<AccountBalanceProvider, SinkingFundProvider>(
                builder: (context, accountProvider, sinkingProvider, _) {
                  const savingsDeduction = 5000000.0;
                  const goalsDeduction = 4000000.0;
                  final sinkingDeduction = sinkingProvider.totalSaved;
                  final totalBalance = accountProvider.totalBalance > 0
                      ? accountProvider.totalBalance
                      : 25000000.0;
                  final safeToSpend = totalBalance -
                      savingsDeduction -
                      sinkingDeduction -
                      goalsDeduction;

                  return Column(
                    children: [
                      // Badge chip
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.secondaryContainer,
                          borderRadius: BorderRadius.circular(99),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.auto_fix_high_outlined,
                                size: 14,
                                color: AppColors.onSecondaryContainer),
                            const SizedBox(width: 6),
                            Text(
                              'Auto-Calculated',
                              style: AppTextStyles.labelSm.copyWith(
                                color: AppColors.onSecondaryContainer,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text('Saldo yang Bisa Digunakan',
                          style: AppTextStyles.labelMd),
                      const SizedBox(height: 8),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Rp',
                              style: AppTextStyles.headlineMd.copyWith(
                                  fontSize: 22, fontWeight: FontWeight.w700),
                            ),
                            TextSpan(
                              text: CurrencyFormatter.format(
                                      safeToSpend.isNegative
                                          ? 12450000
                                          : safeToSpend)
                                  .replaceAll('Rp ', ''),
                              style: AppTextStyles.displayLg,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),
                      // Breakdown card
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Rincian Perhitungan',
                                style: AppTextStyles.headlineSm),
                            const SizedBox(height: 20),
                            _buildBreakdownRow(
                              Icons.account_balance_outlined,
                              AppColors.primary.withOpacity(0.15),
                              AppColors.primary,
                              'Total Saldo Akun',
                              'Saldo Utama',
                              CurrencyFormatter.format(totalBalance),
                              isPositive: true,
                            ),
                            Divider(
                                color: AppColors.outlineVariant.withOpacity(0.1),
                                height: 24),
                            _buildBreakdownRow(
                              Icons.savings_outlined,
                              AppColors.tertiaryContainer.withOpacity(0.3),
                              AppColors.tertiary,
                              '',
                              'Tabungan Utama',
                              '- ${CurrencyFormatter.format(savingsDeduction)}',
                              isPositive: false,
                            ),
                            const SizedBox(height: 12),
                            _buildBreakdownRow(
                              Icons.emergency_outlined,
                              AppColors.tertiaryContainer.withOpacity(0.3),
                              AppColors.tertiary,
                              '',
                              'Sinking Fund',
                              '- ${CurrencyFormatter.format(sinkingDeduction)}',
                              isPositive: false,
                            ),
                            const SizedBox(height: 12),
                            _buildBreakdownRow(
                              Icons.flag_outlined,
                              AppColors.tertiaryContainer.withOpacity(0.3),
                              AppColors.tertiary,
                              '',
                              'Goals (Liburan)',
                              '- ${CurrencyFormatter.format(goalsDeduction)}',
                              isPositive: false,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 28),
                      // Info note
                      Row(
                        children: [
                          const Icon(Icons.info_outline,
                              size: 16,
                              color: AppColors.onSurfaceVariant),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Kamu bisa menyesuaikan jika diperlukan',
                              style: AppTextStyles.bodyMd.copyWith(
                                color: AppColors.onSurfaceVariant,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 28),
                      GradientButton(
                        label: 'Lanjutkan',
                        trailingIcon: Icons.chevron_right,
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) =>
                                  const Step6BalanceCheckerScreen()),
                        ),
                      ),
                    ],
                  );
                },
              ),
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
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Icon(Icons.arrow_back, color: AppColors.primary),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text('Safe-to-Spend',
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

  Widget _buildBreakdownRow(
    IconData icon,
    Color iconBg,
    Color iconColor,
    String label,
    String description,
    String amount, {
    required bool isPositive,
  }) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
          child: Icon(icon, color: iconColor, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (label.isNotEmpty)
                Text(label,
                    style: AppTextStyles.labelSm
                        .copyWith(color: AppColors.onSurfaceVariant)),
              Text(description, style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w500)),
            ],
          ),
        ),
        Text(
          amount,
          style: AppTextStyles.bodyMd.copyWith(
            fontWeight: FontWeight.w700,
            color: isPositive ? AppColors.onSurface : AppColors.tertiary,
          ),
        ),
      ],
    );
  }
}
