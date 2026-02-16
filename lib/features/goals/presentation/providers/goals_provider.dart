import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../data/datasources/goals_local_datasource.dart';
import '../../data/models/goal.dart';
import '../../data/repositories/goals_repository.dart';

import '../../../gamification/presentation/providers/currency_provider.dart';

final goalsRepositoryProvider = Provider<GoalsRepository>((ref) {
  return GoalsRepository(GoalsLocalDataSourceImpl());
});

final goalsProvider = StateNotifierProvider<GoalsNotifier, List<Goal>>((ref) {
  final repository = ref.watch(goalsRepositoryProvider);
  return GoalsNotifier(repository, ref);
});

class GoalsNotifier extends StateNotifier<List<Goal>> {
  final GoalsRepository _repository;
  final Ref ref;

  GoalsNotifier(this._repository, this.ref) : super([]) {
    loadGoals();
  }

  Future<void> loadGoals() async {
    final goals = await _repository.getGoals();
    // Sort by creation date (newest first) or completion status
    state = goals.toList()..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  Future<void> addGoal(String title, int targetHours) async {
    final goal = Goal(
      id: const Uuid().v4(),
      title: title,
      targetMinutes: targetHours * 60,
      createdAt: DateTime.now(),
    );
    await _repository.addGoal(goal);
    await loadGoals();
  }

  Future<void> updateProgress(Goal goal, int minutesToAdd) async {
    final wasCompleted = goal.isCompleted;
    goal.currentMinutes += minutesToAdd;
    if (goal.currentMinutes >= goal.targetMinutes) {
      goal.currentMinutes = goal.targetMinutes;
      goal.isCompleted = true;
    }
    await _repository.updateGoal(goal);
    
    if (!wasCompleted && goal.isCompleted) {
      ref.read(currencyProvider.notifier).addCoins(100); // 100 coins for completing a goal
    }
    
    await loadGoals();
  }

  Future<void> deleteGoal(Goal goal) async {
    await _repository.deleteGoal(goal.id);
    await loadGoals();
  }
}
