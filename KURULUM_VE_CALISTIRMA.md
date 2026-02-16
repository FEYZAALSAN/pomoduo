# Pomoduo - Kurulum ve Çalıştırma Rehberi

## 📋 Gereksinimler

1. **Flutter SDK** (yüklü değilse)
2. **Android Studio** veya **VS Code** (tercihen)
3. **Android Emulator** veya **Fiziksel Cihaz**

## 🚀 Adım 1: Flutter Kurulumu

### Windows için:

1. **Flutter SDK'yı İndirin:**
   - https://docs.flutter.dev/get-started/install/windows
   - Flutter SDK'yı indirin ve `C:\src\flutter` gibi bir yere çıkarın

2. **PATH'e Ekleyin:**
   - Windows arama çubuğuna "environment variables" yazın
   - "Edit the system environment variables" seçin
   - "Environment Variables" butonuna tıklayın
   - "Path" değişkenini seçin ve "Edit" yapın
   - Flutter'ın `bin` klasörünü ekleyin (örn: `C:\src\flutter\bin`)

3. **Kontrol Edin:**
   ```bash
   flutter doctor
   ```

## 📦 Adım 2: Proje Bağımlılıklarını Yükleyin

Proje klasöründe şu komutları çalıştırın:

```bash
# Bağımlılıkları yükle
flutter pub get

# Code generation çalıştır (Riverpod ve Isar için)
flutter pub run build_runner build --delete-conflicting-outputs
```

## 🏃 Adım 3: Uygulamayı Çalıştırın

### Emulator ile:

1. **Android Studio'yu açın**
2. **AVD Manager**'dan bir emulator başlatın
3. Terminal'de:
   ```bash
   flutter run
   ```

### Fiziksel Cihaz ile:

1. **USB Debugging**'i açın (Android cihazda)
2. Cihazı bilgisayara bağlayın
3. Terminal'de:
   ```bash
   flutter devices  # Cihazı görüntülemek için
   flutter run
   ```

## 🔍 Proje Yapısını İnceleme

### VS Code ile:

1. VS Code'u açın
2. `File > Open Folder` ile `c:\pomoduo` klasörünü açın
3. Dosyaları inceleyin:
   - `lib/main.dart` - Ana giriş noktası
   - `lib/features/` - Feature klasörleri
   - `lib/core/` - Core modüller

### Android Studio ile:

1. Android Studio'yu açın
2. `Open` ile `c:\pomoduo` klasörünü açın
3. Project view'da dosyaları inceleyin

## 📱 Uygulama Özellikleri

### Ana Sayfa (Odaklan):
- ⏱️ 25 dakikalık Pomodoro timer
- 📊 Günlük ilerleme göstergesi
- ▶️ Başlat/Duraklat butonları

### İstatistikler Sayfası (Geçmiş):
- 📅 Takvim görünümü
- 🍅 Domates ikonları (renkli)
- ⏱️ Aylık toplam odaklanma süresi

## 🐛 Sorun Giderme

### Flutter bulunamıyor:
- PATH'e Flutter'ı eklediğinizden emin olun
- Terminal'i yeniden başlatın

### Bağımlılık hataları:
```bash
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

### Emulator başlamıyor:
- Android Studio > AVD Manager > Create Virtual Device
- Bir cihaz seçin ve başlatın

## 📚 Önemli Dosyalar

- `lib/main.dart` - Uygulama giriş noktası
- `lib/features/main/presentation/pages/main_page.dart` - Ana navigasyon
- `lib/features/home/presentation/pages/home_page.dart` - Timer sayfası
- `lib/features/statistics/presentation/pages/statistics_page.dart` - Takvim sayfası
- `pubspec.yaml` - Bağımlılıklar

## 🎨 Tema

- **Ana Renk**: Domates Kırmızısı (#FF6347)
- **Minimalist Tasarım**: Kırmızı-Beyaz ağırlıklı

## ✅ Kontrol Listesi

- [ ] Flutter SDK yüklü
- [ ] PATH'e eklendi
- [ ] `flutter pub get` çalıştırıldı
- [ ] `build_runner` çalıştırıldı
- [ ] Emulator veya cihaz hazır
- [ ] `flutter run` başarılı








