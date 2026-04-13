import 'package:flutter/foundation.dart';
import '../../domain/entities/financial_summary.dart';
import '../../domain/repositories/financial_repository.dart';

class AnnualSummaryProvider extends ChangeNotifier {
  final FinancialRepository _repository;

  AnnualSummaryProvider(this._repository);

  AnnualSummary? _summary;
  bool _isLoading = false;
  final int _selectedYear = DateTime.now().year;

  AnnualSummary? get summary => _summary;
  bool get isLoading => _isLoading;
  int get selectedYear => _selectedYear;

  Future<void> load() async {
    _isLoading = true;
    notifyListeners();
    _summary = await _repository.getAnnualSummary(_selectedYear);
    _isLoading = false;
    notifyListeners();
  }
}
