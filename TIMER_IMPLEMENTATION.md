# Timer ve Ana Ekran Implementasyonu

## Oluşturulan Bileşenler

### 1. Timer Provider (`lib/features/pomodoro/presentation/providers/timer_provider.dart`)

Riverpod ile yönetilen timer state management.

**Özellikler:**
- 25 dakika (1500 saniye) varsayılan süre
- Başlat, Duraklat, Devam Et, Sıfırla fonksiyonları
- Timer bittiğinde otomatik olarak DailyRecord'u günceller
- Timer state: `idle`, `running`, `paused`, `completed`

**Kullanım:**
```dart
final timer = ref.watch(timerProvider.notifier);
final timerState = ref.watch(timerProvider);

timer.start();    // Timer'ı başlat
timer.pause();    // Timer'ı duraklat
timer.resume();   // Timer'ı devam ettir
timer.reset();    // Timer'ı sıfırla
```

### 2. Circular Timer Widget (`lib/features/pomodoro/presentation/widgets/circular_timer.dart`)

Büyük, dairesel, minimalist timer görünümü.

**Özellikler:**
- 280x280 piksel dairesel timer
- Circular progress indicator ile görsel ilerleme
- Dakika:saniye formatında zaman gösterimi
- Timer durumunu gösteren metin (Hazır, Çalışıyor, Duraklatıldı, Tamamlandı)
- Tamamlandığında yeşil renk

### 3. Pomodoro Progress Indicator (`lib/features/pomodoro/presentation/widgets/pomodoro_progress_indicator.dart`)

Bugünkü ilerlemeyi gösteren widget.

**Özellikler:**
- Domates ikonları (kırmızı dolu, gri boş)
- "Bugün: 2/4" formatında sayısal gösterim
- Otomatik veritabanı güncellemesi
- Loading ve error state'leri

**Görünüm:**
```
Bugün: 🔴 🔴 ⚪ ⚪  2 / 4
```

### 4. Timer Control Button (`lib/features/pomodoro/presentation/widgets/timer_control_button.dart`)

Timer kontrol butonları.

**Özellikler:**
- Duruma göre değişen buton metni ve ikonu:
  - **Idle**: "Başlat" (▶️)
  - **Running**: "Duraklat" (⏸️)
  - **Paused**: "Devam Et" (▶️)
  - **Completed**: "Yeniden Başlat" (🔄)
- "Sıfırla" butonu (idle ve completed durumlarında gizli)
- Kırmızı tema rengi

### 5. Home Page (`lib/features/home/presentation/pages/home_page.dart`)

Ana ekran layout'u.

**Layout:**
```
┌─────────────────────┐
│   AppBar (Pomoduo)  │
├─────────────────────┤
│                     │
│ Progress Indicator  │
│   (Domates ikonları)│
│                     │
│        ╱╲          │
│       ╱  ╲         │
│      │Timer│        │
│       ╲  ╱         │
│        ╲╱          │
│                     │
│  [Başlat/Duraklat]  │
│                     │
└─────────────────────┘
```

## Timer Mantığı

### Timer Başlatma
1. Kullanıcı "Başlat" butonuna tıklar
2. Timer state `running` olur
3. Her saniye `remainingSeconds` azalır
4. UI otomatik olarak güncellenir

### Timer Tamamlanma
1. `remainingSeconds` 0'a ulaşır
2. Timer state `completed` olur
3. `_onTimerComplete()` çağrılır
4. `DailyRecordService.incrementTodayPomodoro()` ile veritabanı güncellenir
5. Progress indicator otomatik olarak yenilenir

### Veritabanı Entegrasyonu
Timer tamamlandığında:
```dart
final repository = ref.read(pomodoroRepositoryProvider);
final service = DailyRecordService(repository);
await service.incrementTodayPomodoro();
```

Bu işlem:
- Bugünün DailyRecord'unu getirir veya oluşturur
- `completedPomodoros` sayısını 1 artırır
- Status'ü otomatik olarak günceller (empty → partial → completed)

## State Management

### Timer State Model
```dart
class TimerModel {
  final TimerState state;
  final int remainingSeconds;
}
```

### Provider Yapısı
- `timerProvider`: Timer state'i tutar
- `todayRecordProvider`: Bugünün DailyRecord'unu tutar
- `pomodoroRepositoryProvider`: Repository instance'ı

## UI Tasarım Özellikleri

- **Minimalist**: Temiz, sade tasarım
- **Kırmızı-Beyaz Tema**: Pomodoro renkleri
- **Responsive**: Farklı ekran boyutlarına uyumlu
- **Animasyonlu**: Circular progress indicator ile görsel geri bildirim

## Sonraki Adımlar

1. Code generation çalıştır:
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

2. Uygulamayı çalıştır ve test et

3. İsteğe bağlı iyileştirmeler:
   - Ses bildirimleri (timer bittiğinde)
   - Vibrasyon
   - Bildirimler
   - Kısa mola / Uzun mola özellikleri








