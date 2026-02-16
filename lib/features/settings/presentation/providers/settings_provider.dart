import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/services/settings_service.dart';

/// Ayarlar state'i (code generation kullanılmıyor)
final settingsNotifierProvider =
    AsyncNotifierProvider<SettingsNotifier, AppSettings>(SettingsNotifier.new);

class SettingsNotifier extends AsyncNotifier<AppSettings> {
  @override
  Future<AppSettings> build() async {
    return SettingsService.load();
  }

  Future<void> setWorkDuration(int minutes) async {
    final current = state.valueOrNull ?? const AppSettings();
    final next = current.copyWith(
      workDurationMinutes: minutes.clamp(1, 60),
    );
    state = AsyncData(next);
    await SettingsService.save(next);
  }

  Future<void> setBreakDuration(int minutes) async {
    final current = state.valueOrNull ?? const AppSettings();
    final next = current.copyWith(
      breakDurationMinutes: minutes.clamp(1, 30),
    );
    state = AsyncData(next);
    await SettingsService.save(next);
  }

  Future<void> setAutoBreakEnabled(bool enabled) async {
    final current = state.valueOrNull ?? const AppSettings();
    final next = current.copyWith(autoBreakEnabled: enabled);
    state = AsyncData(next);
    await SettingsService.save(next);
  }
}
