import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/timer_provider.dart';
import '../providers/timer_state.dart';
import '../../../../core/config/app_theme.dart';

class TimerControlButton extends ConsumerWidget {
  const TimerControlButton({super.key});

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
        buttonIcon = Icons.play_arrow;
        onPressed = () => timer.start();
        break;
      case TimerState.running:
        buttonText = 'Duraklat';
        buttonIcon = Icons.pause;
        onPressed = () => timer.pause();
        break;
      case TimerState.paused:
        buttonText = 'Devam Et';
        buttonIcon = Icons.play_arrow;
        onPressed = () => timer.resume();
        break;
      case TimerState.completed:
        buttonText = 'Yeniden Başlat';
        buttonIcon = Icons.refresh;
        onPressed = () => timer.reset();
        break;
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton.icon(
          onPressed: onPressed,
          icon: Icon(buttonIcon, size: 24),
          label: Text(
            buttonText,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.primaryRed,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        if (timerState.state != TimerState.idle && timerState.state != TimerState.completed)
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: TextButton.icon(
              onPressed: () => timer.reset(),
              icon: const Icon(Icons.stop),
              label: const Text('Sıfırla'),
              style: TextButton.styleFrom(
                foregroundColor: Colors.grey[700],
              ),
            ),
          ),
      ],
    );
  }
}

