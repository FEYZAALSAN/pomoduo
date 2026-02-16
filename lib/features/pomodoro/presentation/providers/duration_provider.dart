import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'duration_provider.g.dart';

/// Seçilen pomodoro süresini tutan provider (dakika cinsinden)
/// Varsayılan: 25 dakika
/// Aralık: 1-60 dakika
@riverpod
class SelectedDuration extends _$SelectedDuration {
  @override
  int build() {
    return 25; // Varsayılan 25 dakika
  }

  /// Süreyi güncelle (dakika cinsinden)
  void setDuration(int minutes) {
    if (minutes < 1) minutes = 1;
    if (minutes > 60) minutes = 60;
    state = minutes;
  }

  /// Süreyi saniye cinsinden döndür
  int get durationInSeconds => state * 60;
}







