# Pomoduo Proje Yapısı

Bu proje **Clean Architecture** ve **Feature-based** klasör yapısını kullanmaktadır.

## Klasör Yapısı

```
lib/
├── core/                          # Çekirdek (core) modüller
│   ├── config/                    # Uygulama konfigürasyonları
│   │   ├── app_theme.dart         # Tema tanımlamaları
│   │   └── routes/                # Route yönetimi
│   │       └── app_router.dart
│   ├── constants/                 # Sabitler
│   │   └── app_constants.dart
│   ├── database/                  # Veritabanı servisleri
│   │   └── database_service.dart
│   ├── errors/                    # Hata yönetimi
│   │   └── failures.dart
│   ├── utils/                     # Yardımcı fonksiyonlar
│   │   └── date_utils.dart
│   └── widgets/                   # Ortak widget'lar
│       ├── error_widget.dart
│       └── loading_widget.dart
│
├── features/                      # Feature-based modüller
│   ├── home/                      # Ana sayfa
│   │   └── presentation/
│   │       └── pages/
│   │           └── home_page.dart
│   │
│   ├── pomodoro/                  # Pomodoro özelliği
│   │   ├── data/                  # Data katmanı
│   │   │   ├── datasources/       # Veri kaynakları
│   │   │   │   └── pomodoro_local_datasource.dart
│   │   │   └── repositories/      # Repository implementasyonları
│   │   │       └── pomodoro_repository_impl.dart
│   │   ├── domain/                # Domain katmanı (business logic)
│   │   │   ├── models/            # Domain modelleri
│   │   │   │   ├── pomodoro_session.dart
│   │   │   │   └── daily_streak.dart
│   │   │   └── repositories/      # Repository interface'leri
│   │   │       └── pomodoro_repository.dart
│   │   └── presentation/         # Presentation katmanı (UI)
│   │       └── providers/         # Riverpod providers
│   │           └── pomodoro_provider.dart
│   │
│   ├── statistics/                # İstatistikler özelliği
│   │   └── presentation/
│   │       └── pages/
│   │           └── statistics_page.dart
│   │
│   └── settings/                  # Ayarlar özelliği
│       └── presentation/
│           └── pages/
│               └── settings_page.dart
│
└── main.dart                      # Uygulama giriş noktası
```

## Mimari Katmanlar

### 1. **Domain Layer** (Business Logic)
- İş mantığı ve kuralları içerir
- Framework'ten bağımsızdır
- Models ve Repository interface'leri burada bulunur

### 2. **Data Layer**
- Veri kaynaklarına erişim (Isar Database, API, vb.)
- Repository implementasyonları
- Data source'lar (local, remote)

### 3. **Presentation Layer**
- UI bileşenleri (Widgets, Pages)
- State management (Riverpod Providers)
- Kullanıcı etkileşimleri

## Kullanılan Paketler

- **flutter_riverpod**: State management
- **isar**: Yerel veritabanı
- **table_calendar**: Takvim görünümü
- **intl**: Tarih/saat formatlama

## Sonraki Adımlar

1. Isar database schema'larını oluştur
2. Pomodoro timer UI'ını implement et
3. Günlük zincir takibi (streak) özelliğini ekle
4. İstatistikler sayfasını geliştir
5. Ayarlar sayfasını implement et








