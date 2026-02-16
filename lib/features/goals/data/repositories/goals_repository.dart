import '../datasources/goals_local_datasource.dart';
import '../models/goal.dart';

class GoalsRepository {
  final GoalsLocalDataSource _dataSource;

  GoalsRepository(this._dataSource);

  Future<List<Goal>> getGoals() => _dataSource.getGoals();
  Future<void> addGoal(Goal goal) => _dataSource.addGoal(goal);
  Future<void> updateGoal(Goal goal) => _dataSource.updateGoal(goal);
  Future<void> deleteGoal(String id) => _dataSource.deleteGoal(id);
}
