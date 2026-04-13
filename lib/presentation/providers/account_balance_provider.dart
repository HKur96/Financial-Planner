import 'package:flutter/foundation.dart';
import '../../domain/entities/account_balance.dart';
import '../../domain/repositories/financial_repository.dart';

class AccountBalanceProvider extends ChangeNotifier {
  final FinancialRepository _repository;

  AccountBalanceProvider(this._repository);

  List<AccountBalance> _balances = [];
  bool _isLoading = false;

  List<AccountBalance> get balances => _balances;
  bool get isLoading => _isLoading;
  double get totalBalance => _balances.fold(0, (s, b) => s + b.amount);

  Future<void> load() async {
    _isLoading = true;
    notifyListeners();
    _balances = await _repository.getAccountBalances();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> updateBalance(AccountBalance balance) async {
    await _repository.updateAccountBalance(balance);
    _balances = await _repository.getAccountBalances();
    notifyListeners();
  }

  Future<void> updateAmount(String id, double amount) async {
    final balance = _balances.firstWhere((b) => b.id == id);
    await updateBalance(balance.copyWith(amount: amount));
  }
}
