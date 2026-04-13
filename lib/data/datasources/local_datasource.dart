import 'package:hive_flutter/hive_flutter.dart';

import '../../domain/entities/asset_item.dart';
import '../../domain/entities/sinking_fund.dart';
import '../../domain/entities/financial_goal.dart';
import '../../domain/entities/account_balance.dart';
import '../../domain/entities/transaction.dart';
import '../../domain/entities/financial_summary.dart';

/// Box name constants.
abstract class _BoxName {
  static const assets = 'assets';
  static const sinkingFunds = 'sinking_funds';
  static const goals = 'financial_goals';
  static const balances = 'account_balances';
  static const transactions = 'transactions';
}

/// Hive-backed local datasource.
/// On first launch (empty boxes) it seeds mock data matching the Stitch designs.
class LocalDataSource {
  // ─── Hive boxes (opened during init) ──────────────────────────────────────
  late final Box<Map> _assetsBox;
  late final Box<Map> _sinkingFundsBox;
  late final Box<Map> _goalsBox;
  late final Box<Map> _balancesBox;
  late final Box<Map> _transactionsBox;

  // ─── Initialization ────────────────────────────────────────────────────────

  /// Must be awaited before any other method is called.
  Future<void> init() async {
    _assetsBox = await Hive.openBox<Map>(_BoxName.assets);
    _sinkingFundsBox = await Hive.openBox<Map>(_BoxName.sinkingFunds);
    _goalsBox = await Hive.openBox<Map>(_BoxName.goals);
    _balancesBox = await Hive.openBox<Map>(_BoxName.balances);
    _transactionsBox = await Hive.openBox<Map>(_BoxName.transactions);

    if (_assetsBox.isEmpty) await _seedAssets();
    if (_sinkingFundsBox.isEmpty) await _seedSinkingFunds();
    if (_goalsBox.isEmpty) await _seedGoals();
    if (_balancesBox.isEmpty) await _seedBalances();
    if (_transactionsBox.isEmpty) await _seedTransactions();
  }

  // ─── Seeding ───────────────────────────────────────────────────────────────

  Future<void> _seedAssets() async {
    final seeds = [
      const AssetItem(id: 'a1', name: 'Bank Mandiri', amount: 45000000),
      const AssetItem(id: 'a2', name: 'Portofolio Saham', amount: 128500000),
    ];
    for (final s in seeds) {
      await _assetsBox.put(s.id, s.toMap());
    }
  }

  Future<void> _seedSinkingFunds() async {
    final seeds = [
      const SinkingFund(
        id: 's1',
        name: 'Liburan',
        targetAmount: 8000000,
        savedAmount: 5200000,
        iconName: 'beach_access',
      ),
      const SinkingFund(
        id: 's2',
        name: 'Gadget Baru',
        targetAmount: 4500000,
        savedAmount: 1350000,
        iconName: 'smartphone',
      ),
      const SinkingFund(
        id: 's3',
        name: 'Renovasi Kecil',
        targetAmount: 2000000,
        savedAmount: 1800000,
        iconName: 'home_repair_service',
      ),
    ];
    for (final s in seeds) {
      await _sinkingFundsBox.put(s.id, s.toMap());
    }
  }

  Future<void> _seedGoals() async {
    final seeds = [
      const FinancialGoal(
        id: 'g1',
        name: 'Rumah Baru',
        subtitle: 'DP Properti Impian',
        targetAmount: 200000000,
        savedAmount: 45000000,
        iconName: 'home',
        iconBgColor: '#A4F785',
      ),
      const FinancialGoal(
        id: 'g2',
        name: 'Liburan',
        subtitle: 'Keliling Eropa 2025',
        targetAmount: 50000000,
        savedAmount: 8000000,
        iconName: 'flight',
        iconBgColor: '#FFABC9',
      ),
      const FinancialGoal(
        id: 'g3',
        name: 'Pendidikan',
        subtitle: 'Tabungan Kuliah S2',
        targetAmount: 80000000,
        savedAmount: 20000000,
        iconName: 'school',
        iconBgColor: '#50E325',
      ),
    ];
    for (final g in seeds) {
      await _goalsBox.put(g.id, g.toMap());
    }
  }

  Future<void> _seedBalances() async {
    final seeds = [
      const AccountBalance(
        id: 'b1',
        name: 'Rekening Bank',
        subtitle: 'BCA, Mandiri, BNI, dll.',
        amount: 35000000,
        type: AccountType.bank,
        iconName: 'account_balance',
      ),
      const AccountBalance(
        id: 'b2',
        name: 'E-Wallet',
        subtitle: 'GoPay, OVO, Dana, dll.',
        amount: 5000000,
        type: AccountType.eWallet,
        iconName: 'account_balance_wallet',
      ),
      const AccountBalance(
        id: 'b3',
        name: 'Uang Tunai',
        subtitle: 'Dompet, Celengan, dll.',
        amount: 2500000,
        type: AccountType.cash,
        iconName: 'payments',
      ),
    ];
    for (final b in seeds) {
      await _balancesBox.put(b.id, b.toMap());
    }
  }

  Future<void> _seedTransactions() async {
    final seeds = [
      Transaction(
        id: 't1',
        description: 'Gaji Bulanan',
        amount: 15000000,
        category: TransactionCategory.salary,
        date: DateTime(2024, 1, 25),
        isIncome: true,
      ),
      Transaction(
        id: 't2',
        description: 'Indomaret Point',
        amount: 45000,
        category: TransactionCategory.shopping,
        date: DateTime(2024, 1, 24),
        isIncome: false,
      ),
      Transaction(
        id: 't3',
        description: 'Tagihan Listrik PLN',
        amount: 450000,
        category: TransactionCategory.utilities,
        date: DateTime(2024, 1, 20),
        isIncome: false,
      ),
      Transaction(
        id: 't4',
        description: 'Makan Siang',
        amount: 85000,
        category: TransactionCategory.food,
        date: DateTime(2024, 1, 24),
        isIncome: false,
      ),
      Transaction(
        id: 't5',
        description: 'Grab Car',
        amount: 45000,
        category: TransactionCategory.transport,
        date: DateTime(2024, 1, 23),
        isIncome: false,
      ),
    ];
    for (final t in seeds) {
      await _transactionsBox.put(t.id, t.toMap());
    }
  }

  // ─── Assets ────────────────────────────────────────────────────────────────

  List<AssetItem> getAssets() => _assetsBox.values
      .map((m) => AssetItem.fromMap(m))
      .toList();

  Future<void> addAsset(AssetItem asset) =>
      _assetsBox.put(asset.id, asset.toMap());

  Future<void> updateAsset(AssetItem asset) =>
      _assetsBox.put(asset.id, asset.toMap());

  Future<void> deleteAsset(String id) => _assetsBox.delete(id);

  // ─── Sinking Funds ─────────────────────────────────────────────────────────

  List<SinkingFund> getSinkingFunds() => _sinkingFundsBox.values
      .map((m) => SinkingFund.fromMap(m))
      .toList();

  Future<void> addSinkingFund(SinkingFund fund) =>
      _sinkingFundsBox.put(fund.id, fund.toMap());

  Future<void> updateSinkingFund(SinkingFund fund) =>
      _sinkingFundsBox.put(fund.id, fund.toMap());

  // ─── Financial Goals ───────────────────────────────────────────────────────

  List<FinancialGoal> getFinancialGoals() => _goalsBox.values
      .map((m) => FinancialGoal.fromMap(m))
      .toList();

  Future<void> addFinancialGoal(FinancialGoal goal) =>
      _goalsBox.put(goal.id, goal.toMap());

  // ─── Account Balances ──────────────────────────────────────────────────────

  List<AccountBalance> getAccountBalances() => _balancesBox.values
      .map((m) => AccountBalance.fromMap(m))
      .toList();

  Future<void> updateAccountBalance(AccountBalance balance) =>
      _balancesBox.put(balance.id, balance.toMap());

  // ─── Transactions ──────────────────────────────────────────────────────────

  List<Transaction> getTransactions({int? month, int? year}) {
    final all = _transactionsBox.values
        .map((m) => Transaction.fromMap(m))
        .toList()
      ..sort((a, b) => b.date.compareTo(a.date));
    if (month == null && year == null) return all;
    return all.where((t) {
      if (month != null && t.date.month != month) return false;
      if (year != null && t.date.year != year) return false;
      return true;
    }).toList();
  }

  Future<void> addTransaction(Transaction transaction) =>
      _transactionsBox.put(transaction.id, transaction.toMap());

  Future<void> deleteTransaction(String id) =>
      _transactionsBox.delete(id);

  // ─── Derived / Computed summaries (not persisted) ─────────────────────────

  FinancialSummary getFinancialSummary() {
    final balances = getAccountBalances();
    final assets = getAssets();
    final sinkingFunds = getSinkingFunds();

    final totalAccounts = balances.fold<double>(0, (s, b) => s + b.amount);
    final totalAssets =
        assets.fold<double>(0, (s, a) => s + a.amount) + totalAccounts;
    const totalLiabilities = 210000000.0;
    final netWorth = totalAssets - totalLiabilities;
    final totalSinkingFundSaved =
        sinkingFunds.fold<double>(0, (s, f) => s + f.savedAmount);
    const savings = 5000000.0;
    const goals = 4000000.0;
    final safeToSpend =
        totalAccounts - savings - totalSinkingFundSaved - goals;

    return FinancialSummary(
      netWorth: netWorth,
      totalAssets: 1450000000,
      totalLiabilities: totalLiabilities,
      monthlyIncome: 45200000,
      monthlyExpense: 32800000,
      cashflow: 12400000,
      safeToSpend: safeToSpend > 0 ? safeToSpend : 12450000,
      cashflowStatus: 'Sehat Keuangan',
      incomeChangePercent: 12,
      expenseBudgetPercent: 45,
    );
  }

  AnnualSummary getAnnualSummary(int year) {
    return AnnualSummary(
      year: year,
      totalIncome: 542800000,
      totalExpense: 310250000,
      cashflowSurplus: 232550000,
      cachflowChangePercent: 12.4,
      savingRate: 42.8,
      netWorthGrowth: 18,
      assetGrowth: 24,
      monthlyTrend: [
        const MonthlyChartPoint(label: 'JAN', value: 38000000, normalizedHeight: 0.40),
        const MonthlyChartPoint(label: 'FEB', value: 41000000, normalizedHeight: 0.55),
        const MonthlyChartPoint(label: 'MAR', value: 45000000, normalizedHeight: 0.70),
        const MonthlyChartPoint(label: 'APR', value: 40000000, normalizedHeight: 0.45),
        const MonthlyChartPoint(label: 'MEI', value: 55000000, normalizedHeight: 0.85),
        const MonthlyChartPoint(label: 'JUN', value: 43000000, normalizedHeight: 0.65),
        const MonthlyChartPoint(label: 'JUL', value: 42000000, normalizedHeight: 0.60),
        const MonthlyChartPoint(label: 'AGS', value: 37000000, normalizedHeight: 0.40),
        const MonthlyChartPoint(label: 'SEP', value: 48000000, normalizedHeight: 0.75),
        const MonthlyChartPoint(label: 'OKT', value: 58000000, normalizedHeight: 0.95),
        const MonthlyChartPoint(label: 'NOV', value: 44000000, normalizedHeight: 0.65),
        const MonthlyChartPoint(label: 'DES', value: 50000000, normalizedHeight: 0.80),
      ],
      insight:
          'Saving rate Anda mencapai rekor tertinggi di bulan Mei. Terus pertahankan diversifikasi aset untuk pertumbuhan optimal.',
    );
  }

  List<BudgetCategory> getBudgetCategories(int month, int year) => const [
        BudgetCategory(
          name: 'Makanan',
          budgeted: 3000000,
          spent: 2400000,
          iconName: 'restaurant',
          colorType: 'primary',
        ),
        BudgetCategory(
          name: 'Sewa Rumah',
          budgeted: 3500000,
          spent: 3500000,
          iconName: 'home',
          colorType: 'primaryContainer',
        ),
        BudgetCategory(
          name: 'Hiburan',
          budgeted: 1500000,
          spent: 680000,
          iconName: 'movie',
          colorType: 'tertiary',
        ),
      ];
}
