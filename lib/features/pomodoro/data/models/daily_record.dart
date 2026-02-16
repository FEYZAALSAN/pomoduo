import 'package:hive/hive.dart';
import '../../domain/models/daily_record_status.dart';

part 'daily_record.g.dart';

@HiveType(typeId: 0)
class DailyRecord extends HiveObject {
  @HiveField(0)
  late DateTime date;

  @HiveField(1)
  int completedPomodoros = 0;

  @HiveField(2)
  int targetPomodoros = 4; // Varsayılan hedef

  @HiveField(3)
  DailyRecordStatus status = DailyRecordStatus.empty;

  DailyRecord();

  DailyRecord.create({
    required DateTime date,
    this.completedPomodoros = 0,
    this.targetPomodoros = 4,
    this.status = DailyRecordStatus.empty,
  }) {
    this.date = DateTime(date.year, date.month, date.day);
  }

  // Status'ü otomatik hesaplayan helper method
  void updateStatus() {
    if (completedPomodoros == 0) {
      status = DailyRecordStatus.empty;
    } else if (completedPomodoros < targetPomodoros) {
      status = DailyRecordStatus.partial;
    } else {
      status = DailyRecordStatus.completed;
    }
  }

  // Pomodoro sayısını artır ve status'ü güncelle
  void incrementPomodoro() {
    completedPomodoros++;
    updateStatus();
  }

  // Günün tamamlanıp tamamlanmadığını kontrol et
  bool get isCompleted => status == DailyRecordStatus.completed;

  // Günün boş olup olmadığını kontrol et
  bool get isEmpty => status == DailyRecordStatus.empty;

  // Alias for gamification readability
  int get totalPomodoros => completedPomodoros;
}
