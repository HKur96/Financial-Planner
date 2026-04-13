import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/account_balance_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../widgets/gradient_button.dart';
import 'step5_safe_to_spend_screen.dart';

class Step4SaldoAkunScreen extends StatefulWidget {
  const Step4SaldoAkunScreen({super.key});

  @override
  State<Step4SaldoAkunScreen> createState() => _Step4State();
}

class _Step4State extends State<Step4SaldoAkunScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AccountBalanceProvider>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Consumer<AccountBalanceProvider>(
        builder: (context, provider, _) {
          return Column(
            children: [
              _buildHeader(context),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 140),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'LANGKAH 4 DARI 4',
                        style: AppTextStyles.labelSm.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 2,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text('Saldo Akun', style: AppTextStyles.headlineLg),
                      const SizedBox(height: 12),
                      Text(
                        'Atur saldo awal untuk setiap kategori akun Anda. Kami akan menggunakannya sebagai titik awal perjalanan finansial Anda.',
                        style: AppTextStyles.bodyLg.copyWith(
                            color: AppColors.onSurfaceVariant),
                      ),
                      const SizedBox(height: 24),
                      // Hero total balance card
                      Container(
                        padding: const EdgeInsets.all(28),
                        decoration: BoxDecoration(
                          gradient: AppColors.heroGradient,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withOpacity(0.3),
                              blurRadius: 32,
                              offset: const Offset(0, 12),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Total Kekayaan Bersih',
                              style: AppTextStyles.labelMd.copyWith(
                                  color: Colors.white.withOpacity(0.85)),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              CurrencyFormatter.format(provider.totalBalance),
                              style: AppTextStyles.displayLg
                                  .copyWith(color: Colors.white, fontSize: 40),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      // Account balance cards
                      ...provider.balances.map((balance) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _AccountCard(
                              balance: balance,
                              onAmountChanged: (amount) =>
                                  provider.updateAmount(balance.id, amount),
                            ),
                          )),
                      // Add account button
                      GestureDetector(
                        onTap: () {},
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: AppColors.outlineVariant,
                              width: 2,
                              style: BorderStyle.solid,
                            ),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.add_circle_outline,
                                  color: AppColors.onSurfaceVariant),
                              const SizedBox(width: 8),
                              Text(
                                'Tambah Akun Lainnya',
                                style: AppTextStyles.labelMd.copyWith(
                                    color: AppColors.onSurfaceVariant,
                                    fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      GradientButton(
                        label: 'Selesaikan Pengaturan',
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) =>
                                  const Step5SafeToSpendScreen()),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Center(
                        child: Text(
                          'Anda dapat mengubah ini kapan saja di pengaturan.',
                          style: AppTextStyles.bodyMd.copyWith(
                              color: AppColors.onSurfaceVariant),
                          textAlign: TextAlign.center,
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

class _AccountCard extends StatefulWidget {
  final dynamic balance;
  final void Function(double) onAmountChanged;

  const _AccountCard({required this.balance, required this.onAmountChanged});

  @override
  State<_AccountCard> createState() => _AccountCardState();
}

class _AccountCardState extends State<_AccountCard> {
  late final TextEditingController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(
      text: CurrencyFormatter.format(widget.balance.amount)
          .replaceAll('Rp ', ''),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: const BoxDecoration(
                  color: AppColors.secondaryContainer,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.account_balance_outlined,
                    color: AppColors.onSecondaryContainer),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.balance.name, style: AppTextStyles.titleMd),
                  Text(
                    widget.balance.subtitle,
                    style: AppTextStyles.labelMd,
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLowest,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Text(
                  'Rp',
                  style: AppTextStyles.headlineSm.copyWith(
                      fontWeight: FontWeight.w700),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _ctrl,
                    keyboardType: TextInputType.number,
                    onChanged: (v) {
                      final clean = v.replaceAll('.', '');
                      widget.onAmountChanged(double.tryParse(clean) ?? 0);
                    },
                    style: AppTextStyles.headlineSm,
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                      fillColor: Colors.transparent,
                      filled: false,
                    ),
                  ),
                ),
                const Icon(Icons.edit_outlined,
                    color: AppColors.primary, size: 18),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
