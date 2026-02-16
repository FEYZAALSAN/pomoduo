import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/duration_provider.dart';
import '../providers/timer_provider.dart';
import '../providers/timer_state.dart';
import '../../../../core/config/app_theme.dart';

/// Minimal slider - sadece ince çizgi ve küçük daire
class MinimalDurationSlider extends ConsumerWidget {
  const MinimalDurationSlider({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedDuration = ref.watch(selectedDurationProvider);
    final timerState = ref.watch(timerNotifierProvider);
    
    // Timer veya mola çalışırken slider'ı gizle
    final isTimerActive = timerState.state == TimerState.running ||
        timerState.state == TimerState.paused ||
        timerState.state == TimerState.breakRunning ||
        timerState.state == TimerState.breakPaused;
    
    if (isTimerActive) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 48.0, vertical: 24.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Minimal süre gösterimi
          Text(
            '$selectedDuration dk',
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: AppTheme.textLight,
            ),
          ),
          const SizedBox(height: 12),
          // Minimal slider - ince track, küçük thumb
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 2, // İnce track
              thumbShape: const RoundSliderThumbShape(
                enabledThumbRadius: 6, // Küçük thumb
              ),
              overlayShape: const RoundSliderOverlayShape(
                overlayRadius: 12,
              ),
              activeTrackColor: AppTheme.primaryRed,
              inactiveTrackColor: Colors.grey[300],
              thumbColor: AppTheme.primaryRed,
            ),
            child: Slider(
              value: selectedDuration.toDouble(),
              min: 1,
              max: 60,
              divisions: 59,
              onChanged: (value) {
                ref.read(selectedDurationProvider.notifier).setDuration(value.toInt());
                if (timerState.state == TimerState.idle) {
                  ref.read(timerNotifierProvider.notifier).reset();
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}







