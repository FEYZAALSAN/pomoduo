import '../datasources/pomodoro_local_datasource.dart';
import '../../domain/models/pomodoro_session.dart';
import '../../domain/models/daily_streak.dart';
import '../../domain/repositories/pomodoro_repository.dart';
import '../models/daily_record.dart';
import '../../domain/models/daily_record_status.dart';

class PomodoroRepositoryImpl implements PomodoroRepository {
  final PomodoroLocalDataSource localDataSource;

  PomodoroRepositoryImpl(this.localDataSource);

  // Legacy methods
  @override
  Future<void> saveSession(PomodoroSession session) async {
    await localDataSource.saveSession(session);
  }

  @override
  Future<List<PomodoroSession>> getSessions() async {
    return await localDataSource.getSessions();
  }

  @override
  Future<DailyStreak?> getStreakForDate(DateTime date) async {
    return await localDataSource.getStreakForDate(date);
  }

  @override
  Future<void> updateStreak(DailyStreak streak) async {
    await localDataSource.updateStreak(streak);
  }

  @override
  Future<List<DailyStreak>> getAllStreaks() async {
    return await localDataSource.getAllStreaks();
  }

  // DailyRecord methods
  @override
  Future<DailyRecord?> getDailyRecord(DateTime date) async {
    return await localDataSource.getDailyRecord(date);
  }

  @override
  Future<DailyRecord> getOrCreateDailyRecord(DateTime date) async {
    return await localDataSource.getOrCreateDailyRecord(date);
  }

  @override
  Future<void> incrementPomodoro(DateTime date) async {
    await localDataSource.incrementPomodoro(date);
  }

  @override
  Future<void> updateDailyRecordStatus(
    DateTime date,
    DailyRecordStatus status,
  ) async {
    await localDataSource.updateDailyRecordStatus(date, status);
  }

  @override
  Future<List<DailyRecord>> getAllDailyRecords() async {
    return await localDataSource.getAllDailyRecords();
  }

  @override
  Future<List<DailyRecord>> getDailyRecordsInRange(
    DateTime start,
    DateTime end,
  ) async {
    return await localDataSource.getDailyRecordsInRange(start, end);
  }
}

