import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../widgets/gradient_button.dart';
import '../main_shell.dart';

class Step6BalanceCheckerScreen extends StatelessWidget {
  const Step6BalanceCheckerScreen({super.key});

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
              child: Column(
                children: [
                  // Success celebration
                  Container(
                    width: 96,
                    height: 96,
                    decoration: BoxDecoration(
                      color: AppColors.secondaryContainer,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primaryContainer.withOpacity(0.3),
                          blurRadius: 32,
                          spreadRadius: 0,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.check_circle,
                      color: AppColors.onSecondaryContainer,
                      size: 52,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text('Balanced', style: AppTextStyles.headlineLg),
                  const SizedBox(height: 6),
                  Text(
                    'Semua saldo sudah sesuai',
                    style: AppTextStyles.bodyLg.copyWith(
                        color: AppColors.onSurfaceVariant,
                        fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 32),
                  // Equation card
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
                          'ALOKASI DANA',
                          style: AppTextStyles.labelSm.copyWith(
                            fontWeight: FontWeight.w700,
                            letterSpacing: 2,
                          ),
                        ),
                        const SizedBox(height: 12),
                        _buildAllocationRow(Icons.savings_outlined,
                            AppColors.primary, 'Savings', 'Rp 5.000.000'),
                        const SizedBox(height: 10),
                        _buildAllocationRow(Icons.analytics_outlined,
                            AppColors.primary, 'Sinking Funds', 'Rp 2.500.000'),
                        const SizedBox(height: 10),
                        _buildAllocationRow(Icons.flag_outlined,
                            AppColors.primary, 'Goals', 'Rp 10.000.000'),
                        const SizedBox(height: 10),
                        _buildAllocationRow(Icons.shield_outlined,
                            AppColors.primary, 'Safe to Spend', 'Rp 3.500.000'),
                        const SizedBox(height: 24),
                        // Minus operator
                        Center(
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: const BoxDecoration(
                              color: AppColors.onSurface,
                              shape: BoxShape.circle,
                            ),
                            child: const Center(
                              child: Text(
                                '−',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'TOTAL SALDO AKUN',
                          style: AppTextStyles.labelSm.copyWith(
                            fontWeight: FontWeight.w700,
                            letterSpacing: 2,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceContainerLowest,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: AppColors.primaryContainer.withOpacity(0.4),
                              width: 2,
                            ),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.account_balance_outlined,
                                  color: AppColors.primary),
                              const SizedBox(width: 12),
                              const Expanded(
                                child: Text('Total Akun'),
                              ),
                              Text(
                                'Rp 21.000.000',
                                style: AppTextStyles.headlineSm.copyWith(
                                  color: AppColors.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        Divider(
                          color: AppColors.outlineVariant.withOpacity(0.2),
                        ),
                        const SizedBox(height: 16),
                        Center(
                          child: Column(
                            children: [
                              Text(
                                'Selisih Konsistensi',
                                style: AppTextStyles.bodyMd.copyWith(
                                    color: AppColors.onSurfaceVariant),
                              ),
                              const SizedBox(height: 8),
                              RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: '0',
                                      style: AppTextStyles.displayLg,
                                    ),
                                    TextSpan(
                                      text: ',00',
                                      style: AppTextStyles.headlineMd.copyWith(
                                          color: AppColors.onSurfaceVariant),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  GradientButton(
                    label: 'Masuk ke Dashboard',
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const MainShell()),
                        (route) => false,
                      );
                    },
                  ),
                ],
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
            child: Text('Cek Konsistensi',
                style: AppTextStyles.headlineMd
                    .copyWith(color: AppColors.primary)),
          ),
          const SizedBox(width: 40),
        ],
      ),
    );
  }

  Widget _buildAllocationRow(
      IconData icon, Color iconColor, String label, String amount) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: iconColor, size: 20),
          const SizedBox(width: 12),
          Expanded(child: Text(label, style: AppTextStyles.bodyMd)),
          Text(amount,
              style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
