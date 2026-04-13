import 'package:flutter/foundation.dart';
import '../../domain/entities/financial_summary.dart';
import '../../domain/repositories/financial_repository.dart';

class DashboardProvider extends ChangeNotifier {
  final FinancialRepository _repository;

  DashboardProvider(this._repository);

  FinancialSummary? _summary;
  bool _isLoading = false;
  String? _error;

  FinancialSummary? get summary => _summary;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Weekly bar chart heights (normalized 0.0-1.0)
  List<double> get weeklyChartHeights => [0.50, 0.65, 1.0, 0.75, 0.35];
  List<String> get weeklyChartLabels =>
      ['Minggu 1', 'Minggu 2', 'Minggu 3', 'Minggu 4', 'Minggu 5'];

  Future<void> loadSummary() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _summary = await _repository.getFinancialSummary();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
