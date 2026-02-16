import 'package:hive/hive.dart';

import '../../../../core/database/database_service.dart';
import '../models/daily_task.dart';

/// Günlük yapılacaklar listesi için CRUD işlemleri.
class DailyTaskService {
  static Box<DailyTask> get _box => DatabaseService.dailyTasksBox;

  static DateTime _normalize(DateTime d) =>
      DateTime(d.year, d.month, d.day);

  /// Belirli bir güne ait tüm görevleri getirir (tarih sırasına göre).
  static List<DailyTask> getTasksForDate(DateTime date) {
    final day = _normalize(date);
    final list = _box.values
        .where((t) => _normalize(t.date).isAtSameMomentAs(day))
        .toList();
    list.sort((a, b) => a.date.compareTo(b.date));
    return list;
  }

  /// Yeni görev ekler.
  static Future<void> addTask(DailyTask task) async {
    await _box.add(task);
  }

  /// Görevi günceller (tick, başlık, süre değişikliği).
  static Future<void> updateTask(DailyTask task) async {
    await task.save();
  }

  /// Görevi siler.
  static Future<void> deleteTask(DailyTask task) async {
    await task.delete();
  }

  /// Tamamlanma durumunu toggle eder.
  static Future<void> toggleCompleted(DailyTask task) async {
    task.completed = !task.completed;
    await task.save();
  }
}
