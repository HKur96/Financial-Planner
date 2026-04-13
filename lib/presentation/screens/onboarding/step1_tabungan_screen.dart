import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/onboarding_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../widgets/asset_input_card.dart';
import '../../widgets/gradient_button.dart';
import 'step2_sinking_fund_screen.dart';

class Step1TabunganScreen extends StatefulWidget {
  const Step1TabunganScreen({super.key});

  @override
  State<Step1TabunganScreen> createState() => _Step1TabunganScreenState();
}

class _Step1TabunganScreenState extends State<Step1TabunganScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AssetProvider>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Consumer<AssetProvider>(
        builder: (context, provider, _) {
          return Column(
            children: [
              // Header
              _buildHeader(context),
              // Scrollable content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 180),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 24),
                      Text(
                        'Mari susun potret finansial Anda. Mulailah dengan mencatat aset likuid dan instrumen investasi yang Anda miliki saat ini.',
                        style: AppTextStyles.bodyLg.copyWith(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 28),
                      // Asset cards
                      ...provider.assets.map((asset) => Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: AssetInputCard(
                              key: ValueKey(asset.id),
                              id: asset.id,
                              initialName: asset.name,
                              initialAmount: asset.amount,
                              onDelete: () => provider.deleteAsset(asset.id),
                              onChanged: (name, amount) =>
                                  provider.updateAsset(asset.copyWith(
                                name: name,
                                amount: amount,
                              )),
                            ),
                          )),
                      // Add new button
                      GestureDetector(
                        onTap: () => provider.addAsset('Aset Baru', 0),
                        child: Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceContainerLowest,
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: AppColors.outlineVariant.withOpacity(0.35),
                              width: 2,
                              strokeAlign: BorderSide.strokeAlignInside,
                            ),
                          ),
                          child: Column(
                            children: [
                              Container(
                                width: 48,
                                height: 48,
                                decoration: const BoxDecoration(
                                  color: AppColors.secondaryContainer,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.add,
                                    color: AppColors.onSecondaryContainer),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                'Tambah Item',
                                style: AppTextStyles.labelMd.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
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
      // Sticky bottom summary + CTA
      bottomSheet: _buildBottomSummary(context),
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
            child: Text(
              'Tabungan & Investasi',
              style: AppTextStyles.headlineMd.copyWith(color: AppColors.primary),
            ),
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

  Widget _buildBottomSummary(BuildContext context) {
    return Consumer<AssetProvider>(
      builder: (context, provider, _) {
        return Container(
          padding: EdgeInsets.fromLTRB(
              20, 20, 20, MediaQuery.of(context).padding.bottom + 24),
          decoration: BoxDecoration(
            color: AppColors.surface.withOpacity(0.9),
            border: Border(
              top: BorderSide(
                  color: AppColors.outlineVariant.withOpacity(0.15),
                  width: 1),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'TOTAL AKUMULASI',
                          style: AppTextStyles.labelSm.copyWith(
                            fontWeight: FontWeight.w700,
                            letterSpacing: 2,
                          ),
                        ),
                        const SizedBox(height: 4),
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: 'Rp ',
                                style: AppTextStyles.headlineMd.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 20,
                                ),
                              ),
                              TextSpan(
                                text: CurrencyFormatter.format(
                                        provider.totalAmount)
                                    .replaceAll('Rp ', ''),
                                style: AppTextStyles.displayLg.copyWith(
                                  fontSize: 40,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.secondaryContainer,
                      borderRadius: BorderRadius.circular(99),
                    ),
                    child: Text(
                      '+${provider.assets.length} Item',
                      style: AppTextStyles.labelMd.copyWith(
                        color: AppColors.onSecondaryContainer,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              GradientButton(
                label: 'Lanjutkan Ke Ringkasan',
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const Step2SinkingFundScreen()),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
