import 'package:hive_flutter/hive_flutter.dart';
import '../../../../core/database/database_service.dart';
import '../models/achievement.dart';

abstract class GamificationLocalDataSource {
  Future<List<Achievement>> getAchievements();
  Future<void> updateAchievement(Achievement achievement);
  Future<void> initDefaultAchievements();
  Future<int> getCoins();
  Future<void> saveCoins(int coins);
}

class GamificationLocalDataSourceImpl implements GamificationLocalDataSource {
  @override
  Future<List<Achievement>> getAchievements() async {
    final box = DatabaseService.achievementsBox;
    return box.values.toList();
  }

  @override
  Future<void> updateAchievement(Achievement achievement) async {
    await achievement.save();
  }

  @override
  Future<void> initDefaultAchievements() async {
    final box = DatabaseService.achievementsBox;
    if (box.isNotEmpty) return;

    final defaults = [
      Achievement(
        id: 'first_focus',
        title: 'İlk Adım',
        description: 'İlk odaklanma seansını tamamla.',
        iconCodePoint: 0xe530, // directions_run (MaterialIcons)
        conditionType: 'focus_sessions',
        conditionValue: 1,
      ),
      Achievement(
        id: 'focus_master_1',
        title: 'Odak Ustası I',
        description: 'Toplam 5 saat odaklan.',
        iconCodePoint: 0xe838, // star
        conditionType: 'total_minutes',
        conditionValue: 300, // 5 hours * 60
      ),
      Achievement(
        id: 'task_finisher_1',
        title: 'Görev Avcısı',
        description: '5 günlük görev tamamla.',
        iconCodePoint: 0xe86c, // task_alt
        conditionType: 'tasks_completed',
        conditionValue: 5,
      ),
    ];

    for (var achievement in defaults) {
      await box.put(achievement.id, achievement);
    }
  }

  @override
  Future<int> getCoins() async {
    final box = DatabaseService.userDataBox;
    return box.get('coins', defaultValue: 0) as int;
  }

  @override
  Future<void> saveCoins(int coins) async {
    final box = DatabaseService.userDataBox;
    await box.put('coins', coins);
  }
}
