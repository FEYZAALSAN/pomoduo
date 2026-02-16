import 'package:hive/hive.dart';
import '../../../../core/database/database_service.dart';
import '../../domain/models/chain_goal.dart';

class ChainRepository {
  Box<ChainGoal> get _box => DatabaseService.chainsBox;

  List<ChainGoal> getAllChains() {
    return _box.values.toList();
  }

  ChainGoal? getChain(String id) {
    return _box.get(id);
  }

  Future<void> saveChain(ChainGoal chain) async {
    await _box.put(chain.id, chain);
  }

  Future<void> deleteChain(String id) async {
    await _box.delete(id);
  }
  
  // Helper to get the single active chain if design supports only one for now
  // or logic to pick the "main" one.
  // For now, let's assume we might have multiple but we'll return the first one as "active" 
  // or null if none.
  ChainGoal? getFirstChain() {
    if (_box.isEmpty) return null;
    return _box.values.first;
  }
}
