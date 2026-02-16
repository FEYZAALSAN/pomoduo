import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/daily_task.dart';
import '../../data/services/daily_task_service.dart';
import '../../../gamification/presentation/providers/currency_provider.dart';

/// Bugüne ait günlük yapılacaklar listesi (senkron state + yenileme).
final todayTasksProvider =
    StateNotifierProvider<TodayTasksNotifier, List<DailyTask>>((ref) {
  return TodayTasksNotifier(ref);
});

class TodayTasksNotifier extends StateNotifier<List<DailyTask>> {
  final Ref ref;

  TodayTasksNotifier(this.ref) : super(_loadToday());

  static List<DailyTask> _loadToday() {
    return DailyTaskService.getTasksForDate(DateTime.now());
  }

  void refresh() {
    state = _loadToday();
  }

  Future<void> addTask(String title, int durationMinutes) async {
    if (title.trim().isEmpty) return;
    final task = DailyTask.create(
      date: DateTime.now(),
      title: title.trim(),
      durationMinutes: durationMinutes.clamp(1, 60),
    );
    await DailyTaskService.addTask(task);
    refresh();
  }

  Future<void> toggleCompleted(DailyTask task) async {
    await DailyTaskService.toggleCompleted(task);
    // Task object is updated in place by Hive usually, but let's check the service.
    // Assuming it toggles the bool.
    if (task.completed) {
      ref.read(currencyProvider.notifier).addCoins(10);
    } else {
      ref.read(currencyProvider.notifier).removeCoins(10);
    }
    refresh();
  }

  Future<void> deleteTask(DailyTask task) async {
    await DailyTaskService.deleteTask(task);
    refresh();
  }
}
