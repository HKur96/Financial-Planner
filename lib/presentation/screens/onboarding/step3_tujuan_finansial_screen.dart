import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/financial_goal_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../widgets/gradient_button.dart';
import 'step4_saldo_akun_screen.dart';

class Step3TujuanFinansialScreen extends StatefulWidget {
  const Step3TujuanFinansialScreen({super.key});

  @override
  State<Step3TujuanFinansialScreen> createState() => _Step3State();
}

class _Step3State extends State<Step3TujuanFinansialScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<FinancialGoalProvider>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Consumer<FinancialGoalProvider>(
        builder: (context, provider, _) {
          return Column(
            children: [
              _buildHeader(context),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 160),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Mulai\nImpian Anda.',
                        style: AppTextStyles.displayLg.copyWith(fontSize: 48),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Tentukan target yang ingin Anda capai. Kami akan membantu merancang jalan menuju kebebasan finansial Anda.',
                        style: AppTextStyles.bodyLg.copyWith(
                            color: AppColors.onSurfaceVariant),
                      ),
                      const SizedBox(height: 28),
                      // Horizontal scroll goal cards
                      SizedBox(
                        height: 160,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: provider.goals
                              .map((g) => _GoalCard(goal: g))
                              .toList(),
                        ),
                      ),
                      const SizedBox(height: 28),
                      // Input form
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'NAMA TUJUAN',
                              style: AppTextStyles.labelSm.copyWith(
                                fontWeight: FontWeight.w700,
                                letterSpacing: 2,
                              ),
                            ),
                            const SizedBox(height: 8),
                            TextField(
                              onChanged: provider.setNewGoalName,
                              style: AppTextStyles.bodyLg,
                              decoration: InputDecoration(
                                hintText: 'Contoh: Dana Darurat',
                                hintStyle: AppTextStyles.bodyLg.copyWith(
                                  color: AppColors.onSurface.withOpacity(0.3),
                                ),
                                fillColor: AppColors.surfaceContainerLowest,
                                filled: true,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(18),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            Text(
                              'TARGET DANA',
                              style: AppTextStyles.labelSm.copyWith(
                                fontWeight: FontWeight.w700,
                                letterSpacing: 2,
                              ),
                            ),
                            const SizedBox(height: 8),
                            TextField(
                              onChanged: (v) => provider
                                  .setNewGoalTarget(double.tryParse(v) ?? 0),
                              keyboardType: TextInputType.number,
                              style: AppTextStyles.bodyLg,
                              decoration: InputDecoration(
                                prefixText: 'Rp  ',
                                prefixStyle: AppTextStyles.titleMd.copyWith(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w700),
                                hintText: '0',
                                fillColor: AppColors.surfaceContainerLowest,
                                filled: true,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(18),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            // Progress bar (empty state)
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Progres Awal',
                                    style: AppTextStyles.labelMd),
                                Text(
                                  '0%',
                                  style: AppTextStyles.labelMd.copyWith(
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.w700),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(99),
                              child: const LinearProgressIndicator(
                                value: 0,
                                minHeight: 10,
                                backgroundColor: AppColors.surfaceContainerHigh,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                    AppColors.primaryContainer),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Summary totals
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerLowest,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: AppColors.surfaceContainerLow,
                            width: 2,
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Total Target Finansial',
                                      style: AppTextStyles.bodyMd.copyWith(
                                          color: AppColors.onSurfaceVariant)),
                                  const SizedBox(height: 4),
                                  Text(
                                    CurrencyFormatter.format(
                                        provider.totalTarget),
                                    style: AppTextStyles.headlineSm,
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: 52,
                              height: 52,
                              decoration: const BoxDecoration(
                                color: AppColors.surfaceContainer,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                  Icons.account_balance_wallet_outlined,
                                  color: AppColors.outline),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
      bottomNavigationBar: _buildBottomCTA(context),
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
            child: Text('Tujuan Finansial',
                style: AppTextStyles.headlineMd
                    .copyWith(color: AppColors.primary)),
          ),
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: AppColors.surfaceContainerHighest,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.person_outline, size: 20),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomCTA(BuildContext context) {
    return Consumer<FinancialGoalProvider>(
      builder: (context, provider, _) {
        return Container(
          padding: EdgeInsets.fromLTRB(
              20, 16, 20, MediaQuery.of(context).padding.bottom + 20),
          color: AppColors.surface,
          child: Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const Step4SaldoAkunScreen()),
                  ),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Center(
                      child: Text('Lewati',
                          style: AppTextStyles.titleMd
                              .copyWith(fontWeight: FontWeight.w600)),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: GradientButton(
                  label: 'Simpan Tujuan',
                  onPressed: () async {
                    await provider.saveGoal();
                    if (context.mounted) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const Step4SaldoAkunScreen()),
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _GoalCard extends StatelessWidget {
  final dynamic goal;

  const _GoalCard({required this.goal});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: AppColors.secondaryContainer,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.flag_outlined,
                color: AppColors.onSecondaryContainer),
          ),
          const SizedBox(height: 12),
          Text(goal.name, style: AppTextStyles.headlineSm),
          const SizedBox(height: 4),
          Text(goal.subtitle,
              style: AppTextStyles.bodyMd
                  .copyWith(color: AppColors.onSurfaceVariant)),
        ],
      ),
    );
  }
}
