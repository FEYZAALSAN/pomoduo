import 'package:hive_flutter/hive_flutter.dart';
import '../../../../core/database/database_service.dart';
import '../models/goal.dart';

abstract class GoalsLocalDataSource {
  Future<List<Goal>> getGoals();
  Future<void> addGoal(Goal goal);
  Future<void> updateGoal(Goal goal);
  Future<void> deleteGoal(String id);
}

class GoalsLocalDataSourceImpl implements GoalsLocalDataSource {
  @override
  Future<List<Goal>> getGoals() async {
    final box = DatabaseService.goalsBox;
    return box.values.toList();
  }

  @override
  Future<void> addGoal(Goal goal) async {
    final box = DatabaseService.goalsBox;
    await box.put(goal.id, goal);
  }

  @override
  Future<void> updateGoal(Goal goal) async {
    // Hive objects auto-save if they extend HiveObject and are in a box
    await goal.save();
  }

  @override
  Future<void> deleteGoal(String id) async {
    final box = DatabaseService.goalsBox;
    await box.delete(id);
  }
}
