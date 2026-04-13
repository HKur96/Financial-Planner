import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/currency_formatter.dart';

/// Editable asset input card for Step 1 (Tabungan & Investasi).
class AssetInputCard extends StatefulWidget {
  final String id;
  final String initialName;
  final double initialAmount;
  final VoidCallback onDelete;
  final void Function(String name, double amount) onChanged;

  const AssetInputCard({
    super.key,
    required this.id,
    required this.initialName,
    required this.initialAmount,
    required this.onDelete,
    required this.onChanged,
  });

  @override
  State<AssetInputCard> createState() => _AssetInputCardState();
}

class _AssetInputCardState extends State<AssetInputCard> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _amountCtrl;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.initialName);
    _amountCtrl = TextEditingController(
      text: CurrencyFormatter.format(widget.initialAmount)
          .replaceAll('Rp ', ''),
    );
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _amountCtrl.dispose();
    super.dispose();
  }

  void _notify() {
    final amount =
        CurrencyFormatter.parse(_amountCtrl.text.replaceAll('.', ''));
    widget.onChanged(_nameCtrl.text, amount);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'NAMA ASET',
                  style: AppTextStyles.labelSm.copyWith(
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.5,
                  ),
                ),
              ),
              GestureDetector(
                onTap: widget.onDelete,
                child: Icon(Icons.delete_outline,
                    color: AppColors.tertiary, size: 22),
              ),
            ],
          ),
          const SizedBox(height: 6),
          TextField(
            controller: _nameCtrl,
            onChanged: (_) => _notify(),
            style: AppTextStyles.headlineMd,
            decoration: const InputDecoration(
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              contentPadding: EdgeInsets.zero,
              fillColor: Colors.transparent,
              filled: false,
            ),
          ),
          Divider(
            color: AppColors.outlineVariant.withOpacity(0.25),
            height: 28,
          ),
          Text(
            'JUMLAH SALDO (RP)',
            style: AppTextStyles.labelSm.copyWith(
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Rp',
                style: AppTextStyles.titleLg.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: _amountCtrl,
                  onChanged: (_) => _notify(),
                  keyboardType: TextInputType.number,
                  style: AppTextStyles.headlineLg.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 28,
                  ),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                    fillColor: Colors.transparent,
                    filled: false,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
