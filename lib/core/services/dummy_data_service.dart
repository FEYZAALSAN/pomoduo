import '../../features/pomodoro/data/models/daily_record.dart';
import '../../features/pomodoro/domain/models/daily_record_status.dart';
import '../../features/pomodoro/data/services/daily_record_service.dart';
import '../../features/pomodoro/domain/repositories/pomodoro_repository.dart';
import 'dart:math';

/// Dummy data oluşturma servisi
/// İlk açılışta veritabanı boşsa örnek veriler oluşturur
class DummyDataService {
  final PomodoroRepository repository;
  final Random _random = Random();

  DummyDataService(this.repository);

  /// Veritabanı boşsa son 5 güne ait rastgele kayıtlar oluştur
  Future<void> seedDummyDataIfEmpty() async {
    final service = DailyRecordService(repository);
    final allRecords = await service.getAllRecords();

    // Eğer zaten kayıt varsa, dummy data oluşturma
    if (allRecords.isNotEmpty) {
      return;
    }

    final today = DateTime.now();
    final records = <DailyRecord>[];

    // Son 5 gün için rastgele kayıtlar oluştur
    for (int i = 0; i < 5; i++) {
      final date = today.subtract(Duration(days: i));
      final record = _createRandomRecord(date);
      records.add(record);
    }

    // Kayıtları veritabanına ekle
    for (final record in records) {
      // Önce kaydı oluştur
      final existingRecord = await service.getOrCreateDailyRecord(record.date);
      
      // Pomodoro sayısını ayarla
      if (existingRecord.completedPomodoros < record.completedPomodoros) {
        // Pomodoro sayısını artırarak güncelle
        while (existingRecord.completedPomodoros < record.completedPomodoros) {
          await service.incrementPomodoro(record.date);
          final updated = await service.getDailyRecord(record.date);
          if (updated != null) {
            existingRecord.completedPomodoros = updated.completedPomodoros;
          }
        }
      }
      
      // Status'ü güncelle (broken durumu için)
      if (record.status == DailyRecordStatus.broken) {
        await service.updateStatus(record.date, DailyRecordStatus.broken);
      }
    }
  }

  /// Rastgele bir günlük kayıt oluştur
  DailyRecord _createRandomRecord(DateTime date) {
    final normalizedDate = DateTime(date.year, date.month, date.day);
    final target = 4; // Varsayılan hedef
    final randomValue = _random.nextDouble();

    int completedPomodoros;
    DailyRecordStatus status;

    if (randomValue < 0.3) {
      // %30 ihtimal: Tamamlanmış (4 pomodoro)
      completedPomodoros = target;
      status = DailyRecordStatus.completed;
    } else if (randomValue < 0.6) {
      // %30 ihtimal: Yarım kalmış (1-3 pomodoro)
      completedPomodoros = _random.nextInt(3) + 1;
      status = DailyRecordStatus.partial;
    } else if (randomValue < 0.85) {
      // %25 ihtimal: Boş (0 pomodoro)
      completedPomodoros = 0;
      status = DailyRecordStatus.empty;
    } else {
      // %15 ihtimal: Kırılmış zincir
      completedPomodoros = 0;
      status = DailyRecordStatus.broken;
    }

    final record = DailyRecord.create(
      date: normalizedDate,
      completedPomodoros: completedPomodoros,
      targetPomodoros: target,
      status: status,
    );

    return record;
  }
}

