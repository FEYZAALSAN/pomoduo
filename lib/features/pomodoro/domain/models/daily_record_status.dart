import 'package:hive/hive.dart';

part 'daily_record_status.g.dart';

@HiveType(typeId: 1)
enum DailyRecordStatus {
  @HiveField(0)
  empty, // Henüz pomodoro yok
  @HiveField(1)
  partial, // Bazı pomodorolar tamamlandı ama hedefe ulaşılmadı
  @HiveField(2)
  completed, // Hedef pomodoro sayısına ulaşıldı
  @HiveField(3)
  broken, // Zincir kırıldı (gün atlandı)
}
