import 'package:intl/intl.dart';

/// Formats currency values in Indonesian Rupiah format.
class CurrencyFormatter {
  static final _formatter = NumberFormat('#,###', 'id_ID');

  /// Returns e.g. "Rp 1.240.000"
  static String format(double amount) {
    return 'Rp ${_formatter.format(amount.round())}';
  }

  /// Returns compact format e.g. "Rp 1.24M" or "Rp 542.8rb"
  static String formatCompact(double amount) {
    if (amount >= 1000000000) {
      return 'Rp ${(amount / 1000000000).toStringAsFixed(1)}M';
    } else if (amount >= 1000000) {
      return 'Rp ${(amount / 1000000).toStringAsFixed(1)} jt';
    } else if (amount >= 1000) {
      return 'Rp ${(amount / 1000).toStringAsFixed(0)}rb';
    }
    return format(amount);
  }

  /// Parses a formatted string back to double
  static double parse(String value) {
    final cleaned = value.replaceAll('Rp', '').replaceAll('.', '').trim();
    return double.tryParse(cleaned) ?? 0.0;
  }
}
