import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/duration_provider.dart';
import '../providers/timer_provider.dart';
import '../providers/timer_state.dart';
import '../../../../core/config/app_theme.dart';

/// Süre seçimi için slider widget'ı
/// Sadece timer durduğunda görünür ve aktif olur
class DurationSlider extends ConsumerWidget {
  const DurationSlider({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedDuration = ref.watch(selectedDurationProvider);
    final timerState = ref.watch(timerNotifierProvider);
    
    // Timer çalışırken veya duraklatıldığında slider'ı gizle
    final isTimerActive = timerState.state == TimerState.running || 
                         timerState.state == TimerState.paused;
    
    if (isTimerActive) {
      return const SizedBox.shrink();
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Süre',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[700],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppTheme.primaryRed.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '$selectedDuration dk',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.primaryRed,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Slider(
            value: selectedDuration.toDouble(),
            min: 1,
            max: 60,
            divisions: 59,
            activeColor: AppTheme.primaryRed,
            inactiveColor: Colors.grey[300],
            label: '$selectedDuration dakika',
            onChanged: (value) {
              ref.read(selectedDurationProvider.notifier).setDuration(value.toInt());
              // Timer'ı da güncelle (eğer idle durumundaysa)
              if (timerState.state == TimerState.idle) {
                ref.read(timerNotifierProvider.notifier).reset();
              }
            },
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '1 dk',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
              Text(
                '60 dk',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

