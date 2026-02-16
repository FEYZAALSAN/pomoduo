# Takvim ve Zincir Görünümü Implementasyonu

## Oluşturulan Bileşenler

### 1. Monthly Records Provider (`monthly_records_provider.dart`)

Aylık kayıtları ve odaklanma süresini yöneten Riverpod provider'ları.

**Provider'lar:**
- `monthlyRecordsProvider`: Belirli bir ay için tüm DailyRecord'ları Map olarak döner
- `monthlyFocusTimeProvider`: Belirli bir ay için toplam odaklanma süresini (dakika) döner

**Kullanım:**
```dart
final recordsMap = await ref.watch(monthlyRecordsProvider(month).future);
final focusTime = await ref.watch(monthlyFocusTimeProvider(month).future);
```

### 2. Calendar Tomato Builder (`calendar_tomato_builder.dart`)

Takvimdeki her gün için özel domates ikonu widget'ı.

**Renklendirme Mantığı:**

| Durum | Renk | Açıklama |
|-------|------|----------|
| **Hedef Tamamlandı** | 🔴 Parlak Kırmızı | `status == completed` |
| **Yarım Kaldı** | 🟢 Yeşil (Ham) | `status == partial` |
| **Hiç Yapılmadı (Geçmiş)** | ⚫ Çürük/Gri | `status == empty` ve tarih geçmişte |
| **Zincir Kırıldı** | ⚫ Çürük/Gri | `status == broken` |
| **Boş (Bugün/Gelecek)** | ⚪ Şeffaf | Kayıt yok ve tarih bugün veya gelecekte |

**Özellikler:**
- Tarih numarası gösterimi
- Duruma göre renkli domates ikonu
- Bugün için özel vurgulama (kırmızı, kalın yazı)
- Seçili gün için özel stil

### 3. Statistics Page (`statistics_page.dart`)

Ana istatistikler ve takvim sayfası.

**Özellikler:**
- `table_calendar` paketi ile interaktif takvim
- Özel builder ile domates ikonları
- Ay değiştirme (önceki/sonraki ay)
- Gün seçimi
- Ayın toplam odaklanma süresi gösterimi

**Layout:**
```
┌─────────────────────┐
│   AppBar            │
├─────────────────────┤
│                     │
│   📅 Takvim         │
│   (Domates ikonları)│
│                     │
├─────────────────────┤
│  Ayın Toplam Süresi │
│  ⏱️ X saat Y dakika │
└─────────────────────┘
```

## Renklendirme Detayları

### Kırmızı Domates (Tamamlandı)
```dart
status == DailyRecordStatus.completed
color: AppTheme.primaryRed
```
- Hedef pomodoro sayısına ulaşıldı
- Başarılı gün

### Yeşil Domates (Ham/Yarım)
```dart
status == DailyRecordStatus.partial
color: Colors.green[600]
```
- Bazı pomodorolar tamamlandı ama hedefe ulaşılmadı
- İlerleme var ama tamamlanmadı

### Gri Domates (Çürük)
```dart
status == DailyRecordStatus.empty && isPast
// veya
status == DailyRecordStatus.broken
color: Colors.grey[400]
```
- Geçmiş tarihte hiç pomodoro yapılmadı
- Zincir kırıldı

### Şeffaf (Boş)
```dart
record == null && !isPast
```
- Bugün veya gelecek tarih
- Henüz kayıt yok

## Odaklanma Süresi Hesaplama

Her pomodoro 25 dakika olarak hesaplanır:

```dart
totalMinutes = sum(record.completedPomodoros * 25)
```

Örnek:
- 4 pomodoro = 100 dakika = 1 saat 40 dakika
- 8 pomodoro = 200 dakika = 3 saat 20 dakika

## Takvim Özellikleri

### table_calendar Konfigürasyonu
- **Format**: Aylık görünüm
- **Başlangıç Günü**: Pazartesi
- **Locale**: Türkçe (tr_TR)
- **Tarih Aralığı**: 2020-2030

### Interaktif Özellikler
- Ay değiştirme (chevron butonları)
- Gün seçimi (tıklanabilir)
- Bugün vurgulama
- Seçili gün vurgulama

## Navigation

Home page'den statistics sayfasına erişim:
- AppBar'da takvim ikonu butonu
- Tıklanınca `/statistics` route'una yönlendirir

## Veri Akışı

1. **Sayfa Açıldığında:**
   - Mevcut ay için `monthlyRecordsProvider` çağrılır
   - Ayın tüm DailyRecord'ları getirilir
   - Map oluşturulur (tarih -> kayıt)

2. **Ay Değiştirildiğinde:**
   - `onPageChanged` callback'i tetiklenir
   - Yeni ay için provider yeniden çağrılır
   - Takvim güncellenir

3. **Gün Seçildiğinde:**
   - `onDaySelected` callback'i tetiklenir
   - Seçili gün güncellenir
   - UI yeniden render edilir

## Performans

- Provider'lar `autoDispose` kullanır (bellek yönetimi)
- Sadece görüntülenen ay için veri çekilir
- Map yapısı ile O(1) lookup performansı

## Sonraki İyileştirmeler

1. Gün detay sayfası (seçilen güne tıklanınca)
2. Haftalık görünüm
3. Yıllık özet
4. Export özelliği
5. Grafikler ve trend analizi








