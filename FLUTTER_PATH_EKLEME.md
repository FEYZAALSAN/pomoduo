# Flutter PATH'e Ekleme (Windows)

## Adım 1: Flutter'ın Kurulu Olduğu Klasörü Bulun

Flutter'ı genellikle şu yerlere kurarsınız:
- `C:\src\flutter`
- `C:\flutter`
- `C:\Users\[KullanıcıAdı]\flutter`

## Adım 2: PATH'e Ekleyin

### Yöntem 1: GUI ile (Kolay)

1. **Windows tuşu + R** basın
2. `sysdm.cpl` yazın ve Enter'a basın
3. **"Gelişmiş"** sekmesine gidin
4. **"Ortam Değişkenleri"** butonuna tıklayın
5. **"Sistem değişkenleri"** altında **"Path"** değişkenini seçin
6. **"Düzenle"** butonuna tıklayın
7. **"Yeni"** butonuna tıklayın
8. Flutter'ın `bin` klasörünün yolunu yazın (örn: `C:\src\flutter\bin`)
9. **"Tamam"** butonlarına tıklayarak kapatın
10. **Tüm açık terminal/komut istemlerini kapatın ve yeniden açın**

### Yöntem 2: PowerShell ile (Hızlı)

PowerShell'i **Yönetici olarak çalıştırın** ve şu komutu çalıştırın:

```powershell
# Flutter yolunu buraya yazın (örnek: C:\src\flutter\bin)
[Environment]::SetEnvironmentVariable("Path", $env:Path + ";C:\src\flutter\bin", [EnvironmentVariableTarget]::Machine)
```

**ÖNEMLİ:** `C:\src\flutter\bin` yerine kendi Flutter yolunuzu yazın!

## Adım 3: Kontrol Edin

Yeni bir terminal açın ve şu komutu çalıştırın:

```bash
flutter --version
```

Eğer Flutter versiyonu görünüyorsa, başarılı!

## Adım 4: Flutter Doctor

Flutter'ın düzgün kurulup kurulmadığını kontrol edin:

```bash
flutter doctor
```

Bu komut eksik olan şeyleri gösterecektir.








