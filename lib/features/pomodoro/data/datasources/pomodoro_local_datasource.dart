import '../../../../core/database/database_service.dart';
import '../../domain/models/pomodoro_session.dart';
import '../../domain/models/daily_streak.dart';
import '../models/daily_record.dart';
import '../../domain/models/daily_record_status.dart';
import 'package:hive_flutter/hive_flutter.dart';

abstract class PomodoroLocalDataSource {
  Future<void> saveSession(PomodoroSession session);
  Future<List<PomodoroSession>> getSessions();
  Future<DailyStreak?> getStreakForDate(DateTime date);
  Future<void> updateStreak(DailyStreak streak);
  Future<List<DailyStreak>> getAllStreaks();
  
  // DailyRecord methods
  Future<DailyRecord?> getDailyRecord(DateTime date);
  Future<DailyRecord> getOrCreateDailyRecord(DateTime date);
  Future<void> incrementPomodoro(DateTime date);
  Future<void> updateDailyRecordStatus(DateTime date, DailyRecordStatus status);
  Future<List<DailyRecord>> getAllDailyRecords();
  Future<List<DailyRecord>> getDailyRecordsInRange(DateTime start, DateTime end);
}

// Hive database implementation
class PomodoroLocalDataSourceImpl implements PomodoroLocalDataSource {
  Box<DailyRecord> get _box => DatabaseService.dailyRecordsBox;

  // Tarihi key olarak kullanmak için helper
  String _dateKey(DateTime date) {
    final normalized = DateTime(date.year, date.month, date.day);
    return '${normalized.year}-${normalized.month.toString().padLeft(2, '0')}-${normalized.day.toString().padLeft(2, '0')}';
  }

  // PomodoroSession methods (legacy - will be migrated to DailyRecord)
  @override
  Future<void> saveSession(PomodoroSession session) async {
    // TODO: Migrate to DailyRecord if needed
  }

  @override
  Future<List<PomodoroSession>> getSessions() async {
    // TODO: Migrate to DailyRecord if needed
    return [];
  }

  @override
  Future<DailyStreak?> getStreakForDate(DateTime date) async {
    // TODO: Migrate to DailyRecord if needed
    return null;
  }

  @override
  Future<void> updateStreak(DailyStreak streak) async {
    // TODO: Migrate to DailyRecord if needed
  }

  @override
  Future<List<DailyStreak>> getAllStreaks() async {
    // TODO: Migrate to DailyRecord if needed
    return [];
  }

  // DailyRecord methods
  @override
  Future<DailyRecord?> getDailyRecord(DateTime date) async {
    final key = _dateKey(date);
    return _box.get(key);
  }

  @override
  Future<DailyRecord> getOrCreateDailyRecord(DateTime date) async {
    final key = _dateKey(date);
    var record = _box.get(key);
    
    if (record == null) {
      record = DailyRecord.create(date: date);
      await _box.put(key, record);
    }

    return record;
  }

  @override
  Future<void> incrementPomodoro(DateTime date) async {
    final key = _dateKey(date);
    final record = await getOrCreateDailyRecord(date);
    record.incrementPomodoro();
    await _box.put(key, record); // Değişiklikleri kaydet
  }

  @override
  Future<void> updateDailyRecordStatus(
    DateTime date,
    DailyRecordStatus status,
  ) async {
    final key = _dateKey(date);
    final record = await getOrCreateDailyRecord(date);
    record.status = status;
    await _box.put(key, record); // Değişiklikleri kaydet
  }

  @override
  Future<List<DailyRecord>> getAllDailyRecords() async {
    return _box.values.toList();
  }

  @override
  Future<List<DailyRecord>> getDailyRecordsInRange(
    DateTime start,
    DateTime end,
  ) async {
    final normalizedStart = DateTime(start.year, start.month, start.day);
    final normalizedEnd = DateTime(end.year, end.month, end.day);
    
    final allRecords = _box.values.toList();
    return allRecords.where((record) {
      final recordDate = DateTime(record.date.year, record.date.month, record.date.day);
      return (recordDate.isAtSameMomentAs(normalizedStart) || 
              recordDate.isAfter(normalizedStart)) &&
             (recordDate.isAtSameMomentAs(normalizedEnd) || 
              recordDate.isBefore(normalizedEnd));
    }).toList();
  }
}
