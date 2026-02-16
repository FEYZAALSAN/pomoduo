import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/timer_provider.dart';
import '../providers/timer_state.dart';
import '../../../../core/config/app_theme.dart';

class AnimatedTimerControlButton extends ConsumerStatefulWidget {
  const AnimatedTimerControlButton({super.key});

  @override
  ConsumerState<AnimatedTimerControlButton> createState() =>
      _AnimatedTimerControlButtonState();
}

class _AnimatedTimerControlButtonState
    extends ConsumerState<AnimatedTimerControlButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(
        parent: _scaleController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  void _handleTap(VoidCallback? onPressed) {
    if (onPressed != null) {
      _scaleController.forward().then((_) {
        _scaleController.reverse();
        onPressed();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final timer = ref.watch(timerNotifierProvider.notifier);
    final timerState = ref.watch(timerNotifierProvider);

    String buttonText;
    IconData buttonIcon;
    VoidCallback? onPressed;

    switch (timerState.state) {
      case TimerState.idle:
        buttonText = 'Başlat';
        buttonIcon = Icons.play_arrow;
        onPressed = () => _handleTap(() => timer.start());
        break;
      case TimerState.running:
        buttonText = 'Duraklat';
        buttonIcon = Icons.pause;
        onPressed = () => _handleTap(() => timer.pause());
        break;
      case TimerState.paused:
        buttonText = 'Devam Et';
        buttonIcon = Icons.play_arrow;
        onPressed = () => _handleTap(() => timer.resume());
        break;
      case TimerState.completed:
        buttonText = 'Yeniden Başlat';
        buttonIcon = Icons.refresh;
        onPressed = () => _handleTap(() => timer.reset());
        break;
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ScaleTransition(
          scale: _scaleAnimation,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryRed.withOpacity(0.4),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: ElevatedButton.icon(
              onPressed: onPressed,
              icon: Icon(buttonIcon, size: 24),
              label: Text(
                buttonText,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryRed,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
            ),
          ),
        ),
        if (timerState.state != TimerState.idle &&
            timerState.state != TimerState.completed)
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







