import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/timer_provider.dart';
import '../providers/timer_state.dart';
import '../../../../core/config/app_theme.dart';
import '../../../../core/constants/app_constants.dart';

class CircularTimer extends ConsumerWidget {
  const CircularTimer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timerState = ref.watch(timerNotifierProvider);
    final remainingSeconds = timerState.remainingSeconds;

    final progress = 1.0 - (remainingSeconds / AppConstants.pomodoroDuration);
    final minutes = remainingSeconds ~/ 60;
    final seconds = remainingSeconds % 60;

    return SizedBox(
      width: 280,
      height: 280,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background circle
          Container(
            width: 280,
            height: 280,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey[100],
            ),
          ),
          // Progress circle
          SizedBox(
            width: 280,
            height: 280,
            child: CircularProgressIndicator(
              value: progress,
              strokeWidth: 8,
              backgroundColor: Colors.grey[300],
              valueColor: AlwaysStoppedAnimation<Color>(
                timerState.state == TimerState.completed
                    ? Colors.green
                    : AppTheme.primaryRed,
              ),
            ),
          ),
          // Timer text
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}',
                style: const TextStyle(
                  fontSize: 56,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textDark,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _getTimerStateText(timerState.state),
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _getTimerStateText(TimerState state) {
    switch (state) {
      case TimerState.idle:
        return 'Hazır';
      case TimerState.running:
        return 'Çalışıyor';
      case TimerState.paused:
        return 'Duraklatıldı';
      case TimerState.completed:
        return 'Tamamlandı!';
    }
  }
}

