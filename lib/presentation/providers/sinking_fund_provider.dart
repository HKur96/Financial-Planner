import 'package:flutter/foundation.dart';
import '../../domain/entities/sinking_fund.dart';
import '../../domain/repositories/financial_repository.dart';

class SinkingFundProvider extends ChangeNotifier {
  final FinancialRepository _repository;

  SinkingFundProvider(this._repository);

  List<SinkingFund> _funds = [];
  bool _isLoading = false;

  List<SinkingFund> get funds => _funds;
  bool get isLoading => _isLoading;
  double get totalSaved => _funds.fold(0, (s, f) => s + f.savedAmount);

  Future<void> load() async {
    _isLoading = true;
    notifyListeners();
    _funds = await _repository.getSinkingFunds();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addFund(SinkingFund fund) async {
    await _repository.addSinkingFund(fund);
    _funds = await _repository.getSinkingFunds();
    notifyListeners();
  }

  Future<void> updateFund(SinkingFund fund) async {
    await _repository.updateSinkingFund(fund);
    _funds = await _repository.getSinkingFunds();
    notifyListeners();
  }
}
