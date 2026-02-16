import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/timer_provider.dart';
import '../providers/timer_state.dart';
import '../../../../core/config/app_theme.dart';

/// Flat, modern timer button - gölgesiz, hafif yuvarlatılmış
class MinimalTimerButton extends ConsumerWidget {
  const MinimalTimerButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timer = ref.watch(timerNotifierProvider.notifier);
    final timerState = ref.watch(timerNotifierProvider);

    String buttonText;
    IconData buttonIcon;
    VoidCallback? onPressed;

    switch (timerState.state) {
      case TimerState.idle:
        buttonText = 'Başlat';
        buttonIcon = Icons.play_arrow_rounded;
        onPressed = () => timer.start();
        break;
      case TimerState.running:
        buttonText = 'Duraklat';
        buttonIcon = Icons.pause_rounded;
        onPressed = () => timer.pause();
        break;
      case TimerState.paused:
        buttonText = 'Devam Et';
        buttonIcon = Icons.play_arrow_rounded;
        onPressed = () => timer.resume();
        break;
      case TimerState.completed:
        buttonText = 'Yeniden Başlat';
        buttonIcon = Icons.refresh_rounded;
        onPressed = () => timer.reset();
        break;
      case TimerState.breakRunning:
        buttonText = 'Duraklat';
        buttonIcon = Icons.pause_rounded;
        onPressed = () => timer.pause();
        break;
      case TimerState.breakPaused:
        buttonText = 'Devam Et';
        buttonIcon = Icons.play_arrow_rounded;
        onPressed = () => timer.resume();
        break;
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Flat button - gölgesiz, modern
        ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.primaryRed,
            foregroundColor: Colors.white,
            elevation: 0, // Gölgesiz
            padding: const EdgeInsets.symmetric(
              horizontal: 40,
              vertical: 16,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8), // Hafif yuvarlatılmış
            ),
            textStyle: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(buttonIcon, size: 20),
              const SizedBox(width: 8),
              Text(buttonText),
            ],
          ),
        ),
        // Sıfırla / Mola atla butonu
        if (timerState.state != TimerState.idle &&
            timerState.state != TimerState.completed)
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: TextButton(
              onPressed: () {
                if (timerState.state == TimerState.breakRunning ||
                    timerState.state == TimerState.breakPaused) {
                  timer.skipBreak();
                } else {
                  timer.reset();
                }
              },
              style: TextButton.styleFrom(
                foregroundColor: AppTheme.textLight,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                textStyle: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              child: Text(
                (timerState.state == TimerState.breakRunning ||
                        timerState.state == TimerState.breakPaused)
                    ? 'Mola atla'
                    : 'Sıfırla',
              ),
            ),
          ),
      ],
    );
  }
}







