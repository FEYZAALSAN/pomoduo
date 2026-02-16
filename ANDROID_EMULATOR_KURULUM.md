# Android Emulator Kurulumu (Windows)

## Adım 1: Android Studio Kurulumu

1. **Android Studio'yu İndirin:**
   - https://developer.android.com/studio
   - İndirin ve kurun

2. **Android Studio'yu Açın:**
   - İlk açılışta SDK kurulumu yapılacak
   - "Next" ile devam edin

## Adım 2: Android SDK Kurulumu

1. **Android Studio > Settings (File > Settings)**
2. **Appearance & Behavior > System Settings > Android SDK**
3. **SDK Platforms** sekmesinde:
   - ✅ Android 13.0 (Tiramisu) veya daha yeni
   - ✅ Android SDK Platform-Tools
4. **SDK Tools** sekmesinde:
   - ✅ Android SDK Build-Tools
   - ✅ Android Emulator
   - ✅ Android SDK Platform-Tools
   - ✅ Intel x86 Emulator Accelerator (HAXM installer)
5. **Apply** ve **OK** tıklayın

## Adım 3: Emulator Oluşturma

1. **Android Studio > More Actions > Virtual Device Manager**
   - Veya üst menüden **Tools > Device Manager**

2. **Create Device** butonuna tıklayın

3. **Device** seçin:
   - Önerilen: **Pixel 5** veya **Pixel 6**

4. **System Image** seçin:
   - **Release Name**: Tiramisu (API 33) veya daha yeni
   - **ABI**: x86_64 veya arm64-v8a
   - **Download** butonuna tıklayarak indirin

5. **Finish** ile emulator'ü oluşturun

## Adım 4: Emulator'ü Başlatma

1. **Device Manager**'da oluşturduğunuz emulator'ün yanındaki ▶️ (Play) butonuna tıklayın
2. Emulator açılacak (ilk açılış biraz uzun sürebilir)

## Adım 5: Flutter ile Kullanma

Emulator açıldıktan sonra terminal'de:

```bash
# Cihazları kontrol et
flutter devices

# Uygulamayı çalıştır
flutter run
```

## Hızlı Test

Emulator açıkken:

```bash
flutter devices
```

Çıktıda şöyle bir şey görmelisiniz:
```
sdk gphone64 arm64 (mobile) • emulator-5554 • android-arm64  • Android 13 (API 33)
```

## Sorun Giderme

### Emulator yavaş çalışıyor:
- **Settings > System > Advanced > Developer options**
- **Graphics driver preference**: Hardware - GLES 2.0

### HAXM hatası:
- Intel işlemci için HAXM gerekli
- AMD işlemci için Hyper-V veya WHPX kullanın

### Emulator başlamıyor:
- **Tools > SDK Manager > SDK Tools**
- **Android Emulator**'ı güncelleyin
- Bilgisayarı yeniden başlatın

## Alternatif: Fiziksel Cihaz

1. **Android cihazınızda:**
   - **Settings > About phone**
   - **Build number**'a 7 kez tıklayın (Developer options açılır)
   - **Settings > Developer options**
   - **USB debugging**'i açın

2. **USB ile bağlayın:**
   ```bash
   flutter devices
   ```

3. **Uygulamayı çalıştırın:**
   ```bash
   flutter run
   ```








