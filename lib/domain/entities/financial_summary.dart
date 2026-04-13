/// High-level financial summary used by Dashboard.
class FinancialSummary {
  final double netWorth;
  final double totalAssets;
  final double totalLiabilities;
  final double monthlyIncome;
  final double monthlyExpense;
  final double cashflow;
  final double safeToSpend;
  final String cashflowStatus; // e.g. "Sehat Keuangan"
  final double incomeChangePercent;
  final double expenseBudgetPercent;

  const FinancialSummary({
    required this.netWorth,
    required this.totalAssets,
    required this.totalLiabilities,
    required this.monthlyIncome,
    required this.monthlyExpense,
    required this.cashflow,
    required this.safeToSpend,
    required this.cashflowStatus,
    required this.incomeChangePercent,
    required this.expenseBudgetPercent,
  });
}

/// Monthly chart data point
class MonthlyChartPoint {
  final String label;
  final double value;
  final double normalizedHeight; // 0.0 - 1.0

  const MonthlyChartPoint({
    required this.label,
    required this.value,
    required this.normalizedHeight,
  });
}

/// Annual summary for Ringkasan Tahunan screen.
class AnnualSummary {
  final int year;
  final double totalIncome;
  final double totalExpense;
  final double cashflowSurplus;
  final double cachflowChangePercent;
  final double savingRate;
  final double netWorthGrowth;
  final double assetGrowth;
  final List<MonthlyChartPoint> monthlyTrend;
  final String insight;

  const AnnualSummary({
    required this.year,
    required this.totalIncome,
    required this.totalExpense,
    required this.cashflowSurplus,
    required this.cachflowChangePercent,
    required this.savingRate,
    required this.netWorthGrowth,
    required this.assetGrowth,
    required this.monthlyTrend,
    required this.insight,
  });
}

/// Budget category for monthly view.
class BudgetCategory {
  final String name;
  final double budgeted;
  final double spent;
  final String iconName;
  final String colorType; // 'primary', 'primaryContainer', 'tertiary'

  const BudgetCategory({
    required this.name,
    required this.budgeted,
    required this.spent,
    required this.iconName,
    required this.colorType,
  });

  double get progress =>
      budgeted > 0 ? (spent / budgeted).clamp(0.0, 1.0) : 0.0;
}
