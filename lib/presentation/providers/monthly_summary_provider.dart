import 'package:flutter/foundation.dart';
import '../../domain/entities/transaction.dart';
import '../../domain/entities/financial_summary.dart';
import '../../domain/repositories/financial_repository.dart';
import '../../domain/repositories/transaction_repository.dart';

class MonthlySummaryProvider extends ChangeNotifier {
  final FinancialRepository _financialRepository;
  final TransactionRepository _transactionRepository;

  MonthlySummaryProvider(this._financialRepository, this._transactionRepository);

  List<Transaction> _transactions = [];
  List<BudgetCategory> _budgetCategories = [];
  bool _isLoading = false;
  final int _selectedMonth = DateTime.now().month;
  final int _selectedYear = DateTime.now().year;

  List<Transaction> get transactions => _transactions;
  List<BudgetCategory> get budgetCategories => _budgetCategories;
  bool get isLoading => _isLoading;
  int get selectedMonth => _selectedMonth;
  int get selectedYear => _selectedYear;

  double get totalIncome => _transactions
      .where((t) => t.isIncome)
      .fold(0, (s, t) => s + t.amount);

  double get totalExpense => _transactions
      .where((t) => !t.isIncome)
      .fold(0, (s, t) => s + t.amount);

  double get cashflow => totalIncome - totalExpense;

  static const double _monthlyIncome = 15000000;
  static const double _monthlyExpense = 6580000;
  static const double _cashflow = 8420000;

  double get displayIncome => _monthlyIncome;
  double get displayExpense => _monthlyExpense;
  double get displayCashflow => _cashflow;

  Future<void> load() async {
    _isLoading = true;
    notifyListeners();

    _transactions = await _transactionRepository.getTransactions(
      month: _selectedMonth,
      year: _selectedYear,
    );
    _budgetCategories = await _financialRepository.getBudgetCategories(
      _selectedMonth,
      _selectedYear,
    );

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addTransaction(Transaction transaction) async {
    await _transactionRepository.addTransaction(transaction);
    await load();
  }
}
