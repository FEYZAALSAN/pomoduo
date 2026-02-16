import 'package:shared_preferences/shared_preferences.dart';

/// Uygulama ayarları (çalışma süresi, mola süresi, otomatik mola)
class AppSettings {
  final int workDurationMinutes;
  final int breakDurationMinutes;
  final bool autoBreakEnabled;

  const AppSettings({
    this.workDurationMinutes = 25,
    this.breakDurationMinutes = 5,
    this.autoBreakEnabled = false,
  });

  AppSettings copyWith({
    int? workDurationMinutes,
    int? breakDurationMinutes,
    bool? autoBreakEnabled,
  }) {
    return AppSettings(
      workDurationMinutes: workDurationMinutes ?? this.workDurationMinutes,
      breakDurationMinutes: breakDurationMinutes ?? this.breakDurationMinutes,
      autoBreakEnabled: autoBreakEnabled ?? this.autoBreakEnabled,
    );
  }
}

class SettingsService {
  static const String _keyWorkDuration = 'work_duration_minutes';
  static const String _keyBreakDuration = 'break_duration_minutes';
  static const String _keyAutoBreak = 'auto_break_enabled';

  static Future<AppSettings> load() async {
    final prefs = await SharedPreferences.getInstance();
    return AppSettings(
      workDurationMinutes: prefs.getInt(_keyWorkDuration) ?? 25,
      breakDurationMinutes: prefs.getInt(_keyBreakDuration) ?? 5,
      autoBreakEnabled: prefs.getBool(_keyAutoBreak) ?? false,
    );
  }

  static Future<void> save(AppSettings settings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyWorkDuration, settings.workDurationMinutes);
    await prefs.setInt(_keyBreakDuration, settings.breakDurationMinutes);
    await prefs.setBool(_keyAutoBreak, settings.autoBreakEnabled);
  }
}
