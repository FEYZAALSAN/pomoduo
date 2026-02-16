import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/settings_provider.dart';
import '../../../../core/config/app_theme.dart';
import '../../../../core/services/settings_service.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settingsAsync = ref.watch(settingsNotifierProvider);

    return Scaffold(
      backgroundColor: AppTheme.white,
      appBar: AppBar(
        title: Text(
          'Ayarlar',
          style: GoogleFonts.poppins(
            color: AppTheme.textDark,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: AppTheme.white,
        iconTheme: const IconThemeData(color: AppTheme.textDark),
      ),
      body: SafeArea(
        child: settingsAsync.when(
          data: (settings) => _SettingsContent(settings: settings),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, _) => Center(
            child: Text(
              'Ayarlar yüklenemedi',
              style: GoogleFonts.poppins(color: AppTheme.textLight),
            ),
          ),
        ),
      ),
    );
  }
}

class _SettingsContent extends ConsumerWidget {
  const _SettingsContent({required this.settings});

  final AppSettings settings;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      children: [
        // Çalışma süresi
        Text(
          'Çalışma süresi',
          style: GoogleFonts.poppins(
            color: AppTheme.textDark,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  trackHeight: 2,
                  thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                  overlayShape: const RoundSliderOverlayShape(overlayRadius: 12),
                  activeTrackColor: AppTheme.primaryRed,
                  inactiveTrackColor: Colors.grey[300],
                  thumbColor: AppTheme.primaryRed,
                ),
                child: Slider(
                  value: settings.workDurationMinutes.toDouble(),
                  min: 1,
                  max: 60,
                  divisions: 59,
                  onChanged: (v) {
                    ref.read(settingsNotifierProvider.notifier).setWorkDuration(v.toInt());
                  },
                ),
              ),
            ),
            const SizedBox(width: 16),
            SizedBox(
              width: 48,
              child: Text(
                '${settings.workDurationMinutes} dk',
                style: GoogleFonts.poppins(
                  color: AppTheme.textDark,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),

        // Mola süresi
        Text(
          'Mola süresi',
          style: GoogleFonts.poppins(
            color: AppTheme.textDark,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  trackHeight: 2,
                  thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                  overlayShape: const RoundSliderOverlayShape(overlayRadius: 12),
                  activeTrackColor: AppTheme.primaryRed,
                  inactiveTrackColor: Colors.grey[300],
                  thumbColor: AppTheme.primaryRed,
                ),
                child: Slider(
                  value: settings.breakDurationMinutes.toDouble(),
                  min: 1,
                  max: 30,
                  divisions: 29,
                  onChanged: (v) {
                    ref.read(settingsNotifierProvider.notifier).setBreakDuration(v.toInt());
                  },
                ),
              ),
            ),
            const SizedBox(width: 16),
            SizedBox(
              width: 48,
              child: Text(
                '${settings.breakDurationMinutes} dk',
                style: GoogleFonts.poppins(
                  color: AppTheme.textDark,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),

        // Otomatik mola
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Çalışma bitince otomatik mola',
                    style: GoogleFonts.poppins(
                      color: AppTheme.textDark,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Çalışma süresi bittiğinde mola sayacı otomatik başlar',
                    style: GoogleFonts.poppins(
                      color: AppTheme.textLight,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Switch(
              value: settings.autoBreakEnabled,
              onChanged: (v) {
                ref.read(settingsNotifierProvider.notifier).setAutoBreakEnabled(v);
              },
              activeTrackColor: AppTheme.primaryRed,
            ),
          ],
        ),
      ],
    );
  }
}
