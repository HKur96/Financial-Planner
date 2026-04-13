import '../entities/asset_item.dart';
import '../entities/sinking_fund.dart';
import '../entities/financial_goal.dart';
import '../entities/account_balance.dart';
import '../entities/financial_summary.dart';

/// Abstract contract for all financial data operations.
abstract class FinancialRepository {
  // Assets (Step 1)
  Future<List<AssetItem>> getAssets();
  Future<void> addAsset(AssetItem asset);
  Future<void> updateAsset(AssetItem asset);
  Future<void> deleteAsset(String id);

  // Sinking Funds (Step 2)
  Future<List<SinkingFund>> getSinkingFunds();
  Future<void> addSinkingFund(SinkingFund fund);
  Future<void> updateSinkingFund(SinkingFund fund);

  // Financial Goals (Step 3)
  Future<List<FinancialGoal>> getFinancialGoals();
  Future<void> addFinancialGoal(FinancialGoal goal);

  // Account Balances (Step 4)
  Future<List<AccountBalance>> getAccountBalances();
  Future<void> updateAccountBalance(AccountBalance balance);

  // Summary
  Future<FinancialSummary> getFinancialSummary();
  Future<AnnualSummary> getAnnualSummary(int year);
  Future<List<BudgetCategory>> getBudgetCategories(int month, int year);
}
