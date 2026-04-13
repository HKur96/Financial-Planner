import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/sinking_fund_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../widgets/gradient_button.dart';
import 'step3_tujuan_finansial_screen.dart';

class Step2SinkingFundScreen extends StatefulWidget {
  const Step2SinkingFundScreen({super.key});

  @override
  State<Step2SinkingFundScreen> createState() => _Step2State();
}

class _Step2State extends State<Step2SinkingFundScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SinkingFundProvider>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Consumer<SinkingFundProvider>(
        builder: (context, provider, _) {
          return Column(
            children: [
              _buildHeader(context),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 120),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 24),
                      Text(
                        'LANGKAH 2 DARI 3',
                        style: AppTextStyles.labelSm.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 2,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text('Sinking\nFund', style: AppTextStyles.displayLg),
                      const SizedBox(height: 16),
                      Text(
                        'Dana untuk pengeluaran terencana jangka pendek. Atur impianmu tanpa mengganggu kestabilan keuangan utama.',
                        style: AppTextStyles.bodyLg
                            .copyWith(color: AppColors.onSurfaceVariant),
                      ),
                      const SizedBox(height: 24),
                      // Total card
                      Container(
                        padding: const EdgeInsets.all(28),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Total Dana Terkumpul',
                                style: AppTextStyles.labelMd),
                            const SizedBox(height: 8),
                            Text(
                              CurrencyFormatter.format(provider.totalSaved),
                              style: AppTextStyles.headlineLg
                                  .copyWith(color: AppColors.primary),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Target Kamu',
                              style: AppTextStyles.titleLg),
                          GestureDetector(
                            onTap: () {},
                            child: Row(
                              children: [
                                const Icon(Icons.add_circle_outline,
                                    color: AppColors.primary, size: 18),
                                const SizedBox(width: 4),
                                Text(
                                  'Tambah Dana',
                                  style: AppTextStyles.labelMd.copyWith(
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.w700),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      ...provider.funds.map((fund) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _SinkingFundCard(fund: fund),
                          )),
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
            child: Text('Financial Sanctuary',
                style: AppTextStyles.headlineMd.copyWith(
                    color: AppColors.primary)),
          ),
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: AppColors.surfaceContainerHigh,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.person_outline, size: 20),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomCTA(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
          20, 16, 20, MediaQuery.of(context).padding.bottom + 20),
      decoration: const BoxDecoration(color: AppColors.surface),
      child: GradientButton(
        label: 'Lanjutkan ke Summary',
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const Step3TujuanFinansialScreen()),
        ),
      ),
    );
  }
}

class _SinkingFundCard extends StatelessWidget {
  final dynamic fund;

  const _SinkingFundCard({required this.fund});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(24),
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
            child: const Icon(Icons.savings_outlined,
                color: AppColors.onSecondaryContainer, size: 26),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(fund.name,
                        style: AppTextStyles.titleMd.copyWith(
                            fontWeight: FontWeight.w700)),
                    Text(
                      CurrencyFormatter.format(fund.targetAmount),
                      style: AppTextStyles.labelMd.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(99),
                  child: LinearProgressIndicator(
                    value: fund.progress,
                    minHeight: 5,
                    backgroundColor: AppColors.surfaceContainer,
                    valueColor: const AlwaysStoppedAnimation<Color>(
                        AppColors.primaryContainer),
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Terkumpul: ${CurrencyFormatter.format(fund.savedAmount)}',
                      style: AppTextStyles.labelSm,
                    ),
                    Text(
                      '${fund.progressPercent.toInt()}%',
                      style: AppTextStyles.labelSm
                          .copyWith(fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.edit_outlined,
              color: AppColors.onSurfaceVariant, size: 20),
        ],
      ),
    );
  }
}
