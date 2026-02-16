# Veritabanı Modelleri ve Servisleri

## DailyRecord Modeli

`DailyRecord`, her gün için pomodoro verilerini tutan Isar collection modelidir.

### Özellikler

- **id**: Otomatik artan primary key
- **date**: Tarih (unique index ile)
- **completedPomodoros**: Tamamlanan pomodoro sayısı
- **targetPomodoros**: Günlük hedef pomodoro sayısı (varsayılan: 4)
- **status**: Günün durumu (enum)

### Status Değerleri

- `empty`: Henüz pomodoro yok
- `partial`: Bazı pomodorolar tamamlandı ama hedefe ulaşılmadı
- `completed`: Hedef pomodoro sayısına ulaşıldı
- `broken`: Zincir kırıldı (gün atlandı)

### Helper Metodlar

- `updateStatus()`: Status'ü otomatik hesaplar
- `incrementPomodoro()`: Pomodoro sayısını artırır ve status'ü günceller
- `isCompleted`: Günün tamamlanıp tamamlanmadığını kontrol eder
- `isEmpty`: Günün boş olup olmadığını kontrol eder

## Veritabanı Servisleri

### DatabaseService

Isar veritabanını başlatır ve yönetir.

```dart
// Initialize
await DatabaseService.initialize();

// Get instance
final isar = DatabaseService.instance;
```

### PomodoroLocalDataSource

Veritabanı işlemlerini yöneten data source sınıfı.

#### Metodlar

- `getDailyRecord(DateTime date)`: Belirli bir tarih için kayıt getirir
- `getOrCreateDailyRecord(DateTime date)`: Kayıt getirir veya yoksa oluşturur
- `incrementPomodoro(DateTime date)`: Pomodoro sayısını artırır
- `updateDailyRecordStatus(DateTime date, DailyRecordStatus status)`: Status günceller
- `getAllDailyRecords()`: Tüm kayıtları getirir
- `getDailyRecordsInRange(DateTime start, DateTime end)`: Tarih aralığındaki kayıtları getirir

### DailyRecordService

Repository üzerinden günlük kayıt işlemlerini yöneten servis sınıfı.

#### Metodlar

- `getTodayRecord()`: Bugünün kaydını getirir
- `incrementTodayPomodoro()`: Bugün için pomodoro sayısını artırır
- `getRecentRecords(int days)`: Son N günün kayıtlarını getirir
- `calculateCurrentStreak()`: Mevcut zincir (streak) uzunluğunu hesaplar

## Kullanım Örnekleri

### Bir günü getirme

```dart
final service = DailyRecordService(repository);
final today = await service.getTodayRecord();
print('Bugün ${today.completedPomodoros} pomodoro tamamlandı');
```

### Pomodoro sayısını artırma

```dart
final service = DailyRecordService(repository);
await service.incrementTodayPomodoro();
```

### Günün durumunu güncelleme

```dart
final service = DailyRecordService(repository);
await service.updateStatus(
  DateTime.now(),
  DailyRecordStatus.broken,
);
```

### Zincir uzunluğunu hesaplama

```dart
final service = DailyRecordService(repository);
final streak = await service.calculateCurrentStreak();
print('Mevcut zincir: $streak gün');
```

## Code Generation

Isar için code generation çalıştırılmalı:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

Bu komut `daily_record.g.dart` dosyasını oluşturur.








