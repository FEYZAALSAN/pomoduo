import '../models/daily_record.dart';
import '../../domain/models/daily_record_status.dart';
import '../../domain/repositories/pomodoro_repository.dart';

/// DailyRecord işlemleri için servis sınıfı
/// Bu sınıf, repository üzerinden günlük kayıt işlemlerini yönetir
class DailyRecordService {
  final PomodoroRepository repository;

  DailyRecordService(this.repository);

  /// Belirli bir tarih için günlük kaydı getirir
  /// Eğer kayıt yoksa null döner
  Future<DailyRecord?> getDailyRecord(DateTime date) async {
    final normalizedDate = DateTime(date.year, date.month, date.day);
    return await repository.getDailyRecord(normalizedDate);
  }

  /// Belirli bir tarih için günlük kaydı getirir veya yoksa oluşturur
  Future<DailyRecord> getOrCreateDailyRecord(DateTime date) async {
    final normalizedDate = DateTime(date.year, date.month, date.day);
    return await repository.getOrCreateDailyRecord(normalizedDate);
  }

  /// Belirli bir tarih için pomodoro sayısını artırır
  /// Eğer kayıt yoksa oluşturur ve pomodoro sayısını 1 yapar
  Future<void> incrementPomodoro(DateTime date) async {
    final normalizedDate = DateTime(date.year, date.month, date.day);
    await repository.incrementPomodoro(normalizedDate);
  }

  /// Belirli bir tarih için günün durumunu günceller
  /// Örneğin: Zincir kırıldığında status'ü 'broken' yapmak için
  Future<void> updateStatus(DateTime date, DailyRecordStatus status) async {
    final normalizedDate = DateTime(date.year, date.month, date.day);
    await repository.updateDailyRecordStatus(normalizedDate, status);
  }

  /// Bugünün kaydını getirir veya oluşturur
  Future<DailyRecord> getTodayRecord() async {
    return await getOrCreateDailyRecord(DateTime.now());
  }

  /// Bugün için pomodoro sayısını artırır
  Future<void> incrementTodayPomodoro() async {
    await incrementPomodoro(DateTime.now());
  }

  /// Tüm günlük kayıtları getirir
  Future<List<DailyRecord>> getAllRecords() async {
    return await repository.getAllDailyRecords();
  }

  /// Belirli bir tarih aralığındaki kayıtları getirir
  Future<List<DailyRecord>> getRecordsInRange(
    DateTime start,
    DateTime end,
  ) async {
    final normalizedStart = DateTime(start.year, start.month, start.day);
    final normalizedEnd = DateTime(end.year, end.month, end.day);
    return await repository.getDailyRecordsInRange(normalizedStart, normalizedEnd);
  }

  /// Bugünden geriye doğru belirli sayıda günün kayıtlarını getirir
  Future<List<DailyRecord>> getRecentRecords(int days) async {
    final endDate = DateTime.now();
    final startDate = endDate.subtract(Duration(days: days - 1));
    return await getRecordsInRange(startDate, endDate);
  }

  /// Sürekli devam eden zincir (streak) uzunluğunu hesaplar
  /// Bugünden geriye doğru kaç gün üst üste completed veya partial olduğunu sayar
  Future<int> calculateCurrentStreak() async {
    // Current streak logic placeholder
    return 0; // Simplified for now as it's not the main focus of this step
  }
  
  Future<int> getTotalFocusMinutes() async {
    // This is a rough estimate: total pomodoros * 25 (average). 
    // Ideally we'd store exact minutes. 
    // For now, let's sum up all 'totalPomodoros' of all records and multiply by 25.
    final allRecords = await getAllRecords();
    int totalPomodoros = 0;
    for (var record in allRecords) {
      totalPomodoros += record.totalPomodoros;
    }
    return totalPomodoros * 25;
  }
}
