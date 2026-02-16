import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/timer_provider.dart';
import '../providers/timer_state.dart';
import '../providers/duration_provider.dart';
import '../../../../core/config/app_theme.dart';

class AnimatedCircularTimer extends ConsumerStatefulWidget {
  const AnimatedCircularTimer({super.key});

  @override
  ConsumerState<AnimatedCircularTimer> createState() =>
      _AnimatedCircularTimerState();
}

class _AnimatedCircularTimerState
    extends ConsumerState<AnimatedCircularTimer>
    with SingleTickerProviderStateMixin {
  late AnimationController _progressController;
  double _previousProgress = 0.0;

  @override
  void initState() {
    super.initState();
    _progressController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final timerState = ref.watch(timerNotifierProvider);
    final selectedDuration = ref.watch(selectedDurationProvider);
    final remainingSeconds = timerState.remainingSeconds;
    
    // Dinamik süre kullan
    final totalSeconds = selectedDuration * 60;
    final progress = totalSeconds > 0 ? 1.0 - (remainingSeconds / totalSeconds) : 0.0;
    final minutes = remainingSeconds ~/ 60;
    final seconds = remainingSeconds % 60;

    // Smooth progress animation
    if ((progress - _previousProgress).abs() > 0.01) {
      _progressController.animateTo(progress);
      _previousProgress = progress;
    }

    return SizedBox(
      width: 280,
      height: 280,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Glow effect
          Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryRed.withOpacity(0.2),
                  blurRadius: 30,
                  spreadRadius: 5,
                ),
              ],
            ),
          ),
          // Background circle with shadow
          Container(
            width: 280,
            height: 280,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey[50],
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
          ),
          // Progress circle with smooth animation
          AnimatedBuilder(
            animation: _progressController,
            builder: (context, child) {
              return SizedBox(
                width: 280,
                height: 280,
                child: CircularProgressIndicator(
                  value: _progressController.value,
                  strokeWidth: 10,
                  backgroundColor: Colors.grey[200],
                  valueColor: AlwaysStoppedAnimation<Color>(
                    timerState.state == TimerState.completed
                        ? Colors.green
                        : AppTheme.primaryRed,
                  ),
                ),
              );
            },
          ),
          // Timer text with glow
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}',
                style: TextStyle(
                  fontSize: 56,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textDark,
                  letterSpacing: 2,
                  shadows: [
                    Shadow(
                      color: AppTheme.primaryRed.withOpacity(0.3),
                      blurRadius: 10,
                    ),
                  ],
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

