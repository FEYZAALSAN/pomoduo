@echo off
echo Pomoduo Projesi Kurulumu...
echo.

echo [1/3] Flutter bağımlılıklarını yüklüyorum...
flutter pub get
if %errorlevel% neq 0 (
    echo HATA: Flutter yuklu degil veya PATH'e eklenmemis!
    echo Lutfen Flutter'i yukleyin: https://docs.flutter.dev/get-started/install/windows
    pause
    exit /b 1
)

echo.
echo [2/3] Code generation calistiriyorum...
flutter pub run build_runner build --delete-conflicting-outputs
if %errorlevel% neq 0 (
    echo UYARI: Code generation'da hata olabilir, devam ediliyor...
)

echo.
echo [3/3] Kurulum tamamlandi!
echo.
echo Simdi uygulamayi calistirmak icin:
echo   flutter run
echo.
pause








