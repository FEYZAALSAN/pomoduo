import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'gamification_provider.dart';
import '../../data/datasources/gamification_local_datasource.dart';

final currencyProvider = StateNotifierProvider<CurrencyNotifier, int>((ref) {
  final dataSource = ref.watch(gamificationDataSourceProvider);
  return CurrencyNotifier(dataSource);
});

class CurrencyNotifier extends StateNotifier<int> {
  final GamificationLocalDataSource _dataSource;

  CurrencyNotifier(this._dataSource) : super(0) {
    _loadCoins();
  }

  Future<void> _loadCoins() async {
    state = await _dataSource.getCoins();
  }

  Future<void> addCoins(int amount) async {
    final newState = state + amount;
    state = newState;
    await _dataSource.saveCoins(newState);
  }

  Future<void> removeCoins(int amount) async {
    if (state >= amount) {
       final newState = state - amount;
       state = newState;
       await _dataSource.saveCoins(newState);
    }
  }

  Future<void> spend(int amount) => removeCoins(amount);
}
