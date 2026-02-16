import '../models/pomodoro_session.dart';
import '../models/daily_streak.dart';
import '../../data/models/daily_record.dart';
import '../models/daily_record_status.dart';

abstract class PomodoroRepository {
  // Legacy methods (for backward compatibility)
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

