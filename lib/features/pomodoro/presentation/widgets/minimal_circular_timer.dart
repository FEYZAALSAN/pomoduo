import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/timer_provider.dart';
import '../providers/timer_state.dart';
import '../providers/duration_provider.dart';
import '../providers/focus_pet_provider.dart';
import '../../../settings/presentation/providers/settings_provider.dart';
import '../../../../core/config/app_theme.dart';

/// Ultra-minimalist circular timer - ince çizgiler, devasa thin font
class MinimalCircularTimer extends ConsumerStatefulWidget {
  final double size;
  const MinimalCircularTimer({super.key, this.size = 280});

  @override
  ConsumerState<MinimalCircularTimer> createState() =>
      _MinimalCircularTimerState();
}

class _MinimalCircularTimerState
    extends ConsumerState<MinimalCircularTimer>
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
    final settingsAsync = ref.watch(settingsNotifierProvider);
    final remainingSeconds = timerState.remainingSeconds;

    final isBreak = timerState.state == TimerState.breakRunning ||
        timerState.state == TimerState.breakPaused;
    final breakMinutes = settingsAsync.valueOrNull?.breakDurationMinutes ?? 5;
    final totalSeconds =
        isBreak ? breakMinutes * 60 : selectedDuration * 60;
    final progress =
        totalSeconds > 0 ? 1.0 - (remainingSeconds / totalSeconds) : 0.0;
    final minutes = remainingSeconds ~/ 60;
    final seconds = remainingSeconds % 60;

    // Smooth progress animation
    if ((progress - _previousProgress).abs() > 0.01) {
      _progressController.animateTo(progress);
      _previousProgress = progress;
    }

    final scaleFactor = widget.size / 280.0;

    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // İnce progress circle
          AnimatedBuilder(
            animation: _progressController,
            builder: (context, child) {
              return SizedBox(
                width: widget.size,
                height: widget.size,
                child: CircularProgressIndicator(
                  value: _progressController.value,
                  strokeWidth: 3 * scaleFactor, // İnce çizgi
                  backgroundColor: Colors.grey[200],
                  valueColor: AlwaysStoppedAnimation<Color>(
                    timerState.state == TimerState.completed
                        ? Colors.green[400]!
                        : isBreak
                            ? Colors.brown[400]!
                            : AppTheme.primaryRed,
                  ),
                ),
              );
            },
          ),
          // Devasa thin font timer text ve Focus Pet ikonu
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Mola etiketi veya Focus Pet ikonu
              if (isBreak)
                Padding(
                  padding: EdgeInsets.only(bottom: 8 * scaleFactor),
                  child: Text(
                    'Mola',
                    style: GoogleFonts.poppins(
                      fontSize: 14 * scaleFactor,
                      fontWeight: FontWeight.w500,
                      color: Colors.brown[600],
                    ),
                  ),
                )
              else
                AnimatedBuilder(
                  animation: _progressController,
                  builder: (context, child) {
                    final petIcon = ref.watch(focusPetIconProvider);
                    final petColor = ref.watch(focusPetColorProvider);
                    final isRunning = timerState.state == TimerState.running;

                    return AnimatedOpacity(
                      opacity: isRunning ? 1.0 : 0.6,
                      duration: const Duration(milliseconds: 300),
                      child: Icon(
                        petIcon,
                        size: 32 * scaleFactor,
                        color: petColor,
                      ),
                    );
                  },
                ),
              SizedBox(height: 12 * scaleFactor),
              // Timer text
              Text(
                '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}',
                style: GoogleFonts.poppins(
                  fontSize: 72 * scaleFactor,
                  fontWeight: FontWeight.w100, // Ultra thin
                  color: AppTheme.textDark,
                  letterSpacing: 0,
                  height: 1.0,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

