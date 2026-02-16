# Navigasyon ve Birleştirme Implementasyonu

## Oluşturulan Bileşenler

### 1. Main Page (`lib/features/main/presentation/pages/main_page.dart`)

Ana navigasyon sayfası. BottomNavigationBar ile iki sayfayı birleştirir.

**Özellikler:**
- BottomNavigationBar ile tab navigasyonu
- IndexedStack kullanarak sayfa state'lerini korur
- İki tab:
  - **Sol Tab**: "Odaklan" (Timer) - HomePage
  - **Sağ Tab**: "Geçmiş" (Calendar) - StatisticsPage

**Tab Yapısı:**
```
┌─────────────────────┐
│                     │
│   Sayfa İçeriği     │
│                     │
├─────────────────────┤
│ ⏱️ Odaklan │ 📅 Geçmiş │
└─────────────────────┘
```

### 2. Tema Güncellemeleri

**Domates Kırmızısı (#FF6347):**
```dart
static const Color primaryRed = Color(0xFFFF6347);
```

Bu renk tüm uygulamada kullanılır:
- Butonlar
- Progress indicator
- Domates ikonları
- BottomNavigationBar seçili item
- Circular timer progress

### 3. Main.dart Güncellemesi

**Değişiklikler:**
- Route yapısı kaldırıldı (artık gerekli değil)
- MainPage direkt home olarak ayarlandı
- Daha basit ve direkt yapı

**Önceki Yapı:**
```dart
MaterialApp(
  onGenerateRoute: AppRouter.generateRoute,
  initialRoute: AppRouter.home,
)
```

**Yeni Yapı:**
```dart
MaterialApp(
  home: const MainPage(),
)
```

## Navigasyon Yapısı

### BottomNavigationBar

**Sol Tab - Odaklan:**
- İkon: ⏱️ Timer
- Sayfa: HomePage
- İçerik:
  - Progress indicator
  - Circular timer
  - Control buttons

**Sağ Tab - Geçmiş:**
- İkon: 📅 Calendar
- Sayfa: StatisticsPage
- İçerik:
  - Takvim görünümü
  - Domates ikonları
  - Aylık odaklanma süresi

### IndexedStack Kullanımı

IndexedStack kullanılmasının avantajları:
- Sayfa state'leri korunur (timer durumu kaybolmaz)
- Hızlı geçiş (sayfa yeniden build edilmez)
- Daha iyi performans

## Renk Paleti

### Domates Kırmızısı (#FF6347)
- **Primary Color**: Tüm vurgular için
- **RGB**: (255, 99, 71)
- **Kullanım Alanları**:
  - Butonlar
  - Progress indicator
  - Domates ikonları (tamamlanmış)
  - BottomNavigationBar seçili item
  - Circular timer progress

### Diğer Renkler
- **Secondary Red**: #D62828
- **Light Red**: #FF6B6B
- **White**: #FFFFFF
- **Light Gray**: #F5F5F5
- **Dark Gray**: #2B2B2B

## Uygulama Yapısı

```
PomoduoApp
└── MainPage
    ├── HomePage (Timer)
    │   ├── PomodoroProgressIndicator
    │   ├── CircularTimer
    │   └── TimerControlButton
    └── StatisticsPage (Calendar)
        ├── TableCalendar
        ├── CalendarTomatoBuilder
        └── MonthlyFocusTime
```

## Kullanıcı Deneyimi

### Tab Geçişleri
1. Kullanıcı alt menüden tab seçer
2. IndexedStack sayfayı gösterir
3. Önceki sayfa state'i korunur
4. Hızlı ve akıcı geçiş

### State Yönetimi
- Her sayfa kendi state'ini yönetir
- Timer çalışırken tab değiştirilse bile timer durmaz
- Takvim sayfası her açılışta güncel veriyi gösterir

## Başlatma

Uygulama artık tamamen başlatılabilir:

1. **Database Initialization**: Isar database başlatılır
2. **MainPage**: Ana sayfa olarak ayarlanır
3. **BottomNavigationBar**: İki tab arasında geçiş
4. **Tema**: Domates kırmızısı ile uyumlu

## Sonraki Adımlar

1. Code generation çalıştır:
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

2. Uygulamayı çalıştır:
   ```bash
   flutter run
   ```

3. Test et:
   - Tab'lar arasında geçiş yap
   - Timer'ı başlat ve tab değiştir (timer durmamalı)
   - Takvimde domates ikonlarını gör
   - Renklerin doğru olduğunu kontrol et

## Özellikler Özeti

✅ BottomNavigationBar ile iki sayfa birleştirildi
✅ Domates kırmızısı (#FF6347) tema rengi olarak ayarlandı
✅ Main.dart güncellendi ve basitleştirildi
✅ Uygulama başlatılabilir hale getirildi
✅ Sayfa state'leri korunuyor (IndexedStack)
✅ Hızlı ve akıcı navigasyon








