import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../pomodoro/presentation/providers/pomodoro_provider.dart';
import '../../../pomodoro/data/services/daily_record_service.dart';
import '../../../pomodoro/data/models/daily_record.dart';

part 'monthly_records_provider.g.dart';

@riverpod
Future<Map<DateTime, DailyRecord>> monthlyRecords(
  MonthlyRecordsRef ref,
  DateTime month,
) async {
  final repository = ref.watch(pomodoroRepositoryProvider);
  final service = DailyRecordService(repository);

  // Ayın ilk ve son gününü hesapla
  final firstDay = DateTime(month.year, month.month, 1);
  final lastDay = DateTime(month.year, month.month + 1, 0);

  // Ayın tüm kayıtlarını getir
  final records = await service.getRecordsInRange(firstDay, lastDay);

  // Map oluştur (tarih -> kayıt)
  final map = <DateTime, DailyRecord>{};
  for (final record in records) {
    final normalizedDate = DateTime(
      record.date.year,
      record.date.month,
      record.date.day,
    );
    map[normalizedDate] = record;
  }

  return map;
}

@riverpod
Future<int> monthlyFocusTime(
  MonthlyFocusTimeRef ref,
  DateTime month,
) async {
  final recordsMap = await ref.watch(monthlyRecordsProvider(month).future);
  
  // Her pomodoro 25 dakika (1500 saniye)
  const pomodoroDurationMinutes = 25;
  int totalMinutes = 0;

  for (final record in recordsMap.values) {
    totalMinutes += record.completedPomodoros * pomodoroDurationMinutes;
  }

  return totalMinutes;
}








