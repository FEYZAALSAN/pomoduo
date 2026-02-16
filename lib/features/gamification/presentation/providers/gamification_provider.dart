import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/gamification_local_datasource.dart';
import '../../data/models/achievement.dart';

final gamificationDataSourceProvider = Provider<GamificationLocalDataSource>((ref) {
  return GamificationLocalDataSourceImpl();
});

final gamificationProvider = StateNotifierProvider<GamificationNotifier, List<Achievement>>((ref) {
  final dataSource = ref.watch(gamificationDataSourceProvider);
  return GamificationNotifier(dataSource);
});

class GamificationNotifier extends StateNotifier<List<Achievement>> {
  final GamificationLocalDataSource _dataSource;

  GamificationNotifier(this._dataSource) : super([]) {
    initialize();
  }

  Future<void> initialize() async {
    await _dataSource.initDefaultAchievements();
    await loadAchievements();
  }

  Future<void> loadAchievements() async {
    state = await _dataSource.getAchievements();
  }

  // Check achievements logic
  Future<List<Achievement>> checkAchievements({
    int totalFocusMinutes = 0,
    int completedTasksCount = 0,
    int totalSessions = 0,
  }) async {
    final unlockedNow = <Achievement>[];
    for (var achievement in state) {
      if (achievement.isUnlocked) continue;

      bool shouldUnlock = false;
      switch (achievement.conditionType) {
        case 'focus_sessions':
          if (totalSessions >= achievement.conditionValue) shouldUnlock = true;
          break;
        case 'total_minutes':
          if (totalFocusMinutes >= achievement.conditionValue) shouldUnlock = true;
          break;
        case 'tasks_completed':
          if (completedTasksCount >= achievement.conditionValue) shouldUnlock = true;
          break;
      }

      if (shouldUnlock) {
        achievement.isUnlocked = true;
        await _dataSource.updateAchievement(achievement);
        unlockedNow.add(achievement);
      }
    }

    if (unlockedNow.isNotEmpty) {
      loadAchievements(); // Refresh state
    }
    return unlockedNow;
  }
}
