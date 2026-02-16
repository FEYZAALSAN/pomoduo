import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../domain/models/chain_goal.dart';
import '../../data/repositories/chain_repository.dart';

class ChainNotifier extends StateNotifier<List<ChainGoal>> {
  final ChainRepository _repository;

  ChainNotifier(this._repository) : super([]) {
    loadChains();
  }

  void loadChains() {
    state = _repository.getAllChains();
  }

  Future<void> createChain(String title, int totalDays, DateTime startDate) async {
    final id = const Uuid().v4();
    final newChain = ChainGoal(
      id: id,
      title: title,
      totalDays: totalDays,
      startDate: startDate,
    );
    await _repository.saveChain(newChain);
    loadChains();
  }

  Future<void> deleteChain(String id) async {
    await _repository.deleteChain(id);
    loadChains();
  }

  Future<void> toggleDay(String chainId, DateTime date) async {
    final chain = _repository.getChain(chainId);
    if (chain != null) {
      await chain.toggleDay(date);
      // Since it's a HiveObject, it saves itself, but we need to notify UI
      // and maybe reload to be safe and trigger state change
      // or just clone/update state
      loadChains(); 
    }
  }
}

final chainRepositoryProvider = Provider<ChainRepository>((ref) {
  return ChainRepository();
});

final chainProvider = StateNotifierProvider<ChainNotifier, List<ChainGoal>>((ref) {
  final repository = ref.watch(chainRepositoryProvider);
  return ChainNotifier(repository);
});
