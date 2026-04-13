import 'package:flutter/foundation.dart';
import '../../domain/entities/asset_item.dart';
import '../../domain/repositories/financial_repository.dart';

class OnboardingProvider extends ChangeNotifier {
  int _currentStep = 1;
  int get currentStep => _currentStep;

  void goToStep(int step) {
    _currentStep = step;
    notifyListeners();
  }

  void nextStep() {
    if (_currentStep < 6) {
      _currentStep++;
      notifyListeners();
    }
  }

  void reset() {
    _currentStep = 1;
    notifyListeners();
  }
}

class AssetProvider extends ChangeNotifier {
  final FinancialRepository _repository;

  AssetProvider(this._repository);

  List<AssetItem> _assets = [];
  bool _isLoading = false;

  List<AssetItem> get assets => _assets;
  bool get isLoading => _isLoading;

  double get totalAmount =>
      _assets.fold(0, (sum, a) => sum + a.amount);

  Future<void> load() async {
    _isLoading = true;
    notifyListeners();
    _assets = await _repository.getAssets();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addAsset(String name, double amount) async {
    final item = AssetItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      amount: amount,
    );
    await _repository.addAsset(item);
    _assets = await _repository.getAssets();
    notifyListeners();
  }

  Future<void> updateAsset(AssetItem asset) async {
    await _repository.updateAsset(asset);
    _assets = await _repository.getAssets();
    notifyListeners();
  }

  Future<void> deleteAsset(String id) async {
    await _repository.deleteAsset(id);
    _assets = await _repository.getAssets();
    notifyListeners();
  }
}
