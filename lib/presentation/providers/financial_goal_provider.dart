import 'package:flutter/foundation.dart';
import '../../domain/entities/financial_goal.dart';
import '../../domain/repositories/financial_repository.dart';

class FinancialGoalProvider extends ChangeNotifier {
  final FinancialRepository _repository;

  FinancialGoalProvider(this._repository);

  List<FinancialGoal> _goals = [];
  bool _isLoading = false;
  String _newGoalName = '';
  double _newGoalTarget = 0;

  List<FinancialGoal> get goals => _goals;
  bool get isLoading => _isLoading;
  String get newGoalName => _newGoalName;
  double get newGoalTarget => _newGoalTarget;
  double get totalTarget => _goals.fold(0, (s, g) => s + g.targetAmount);

  void setNewGoalName(String name) {
    _newGoalName = name;
    notifyListeners();
  }

  void setNewGoalTarget(double amount) {
    _newGoalTarget = amount;
    notifyListeners();
  }

  Future<void> load() async {
    _isLoading = true;
    notifyListeners();
    _goals = await _repository.getFinancialGoals();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> saveGoal() async {
    if (_newGoalName.isEmpty || _newGoalTarget <= 0) return;
    final goal = FinancialGoal(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: _newGoalName,
      subtitle: '',
      targetAmount: _newGoalTarget,
      savedAmount: 0,
      iconName: 'flag',
      iconBgColor: '#A4F785',
    );
    await _repository.addFinancialGoal(goal);
    _goals = await _repository.getFinancialGoals();
    _newGoalName = '';
    _newGoalTarget = 0;
    notifyListeners();
  }
}
