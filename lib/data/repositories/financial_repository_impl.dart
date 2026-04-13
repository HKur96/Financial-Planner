import '../../domain/entities/asset_item.dart';
import '../../domain/entities/sinking_fund.dart';
import '../../domain/entities/financial_goal.dart';
import '../../domain/entities/account_balance.dart';
import '../../domain/entities/financial_summary.dart';
import '../../domain/repositories/financial_repository.dart';
import '../datasources/local_datasource.dart';

class FinancialRepositoryImpl implements FinancialRepository {
  final LocalDataSource _dataSource;

  const FinancialRepositoryImpl(this._dataSource);

  // ── Assets ──────────────────────────────────────────────────────────────────
  @override
  Future<List<AssetItem>> getAssets() async => _dataSource.getAssets();

  @override
  Future<void> addAsset(AssetItem asset) => _dataSource.addAsset(asset);

  @override
  Future<void> updateAsset(AssetItem asset) => _dataSource.updateAsset(asset);

  @override
  Future<void> deleteAsset(String id) => _dataSource.deleteAsset(id);

  // ── Sinking Funds ───────────────────────────────────────────────────────────
  @override
  Future<List<SinkingFund>> getSinkingFunds() async =>
      _dataSource.getSinkingFunds();

  @override
  Future<void> addSinkingFund(SinkingFund fund) =>
      _dataSource.addSinkingFund(fund);

  @override
  Future<void> updateSinkingFund(SinkingFund fund) =>
      _dataSource.updateSinkingFund(fund);

  // ── Financial Goals ─────────────────────────────────────────────────────────
  @override
  Future<List<FinancialGoal>> getFinancialGoals() async =>
      _dataSource.getFinancialGoals();

  @override
  Future<void> addFinancialGoal(FinancialGoal goal) =>
      _dataSource.addFinancialGoal(goal);

  // ── Account Balances ────────────────────────────────────────────────────────
  @override
  Future<List<AccountBalance>> getAccountBalances() async =>
      _dataSource.getAccountBalances();

  @override
  Future<void> updateAccountBalance(AccountBalance balance) =>
      _dataSource.updateAccountBalance(balance);

  // ── Summaries ───────────────────────────────────────────────────────────────
  @override
  Future<FinancialSummary> getFinancialSummary() async =>
      _dataSource.getFinancialSummary();

  @override
  Future<AnnualSummary> getAnnualSummary(int year) async =>
      _dataSource.getAnnualSummary(year);

  @override
  Future<List<BudgetCategory>> getBudgetCategories(int month, int year) async =>
      _dataSource.getBudgetCategories(month, year);
}
