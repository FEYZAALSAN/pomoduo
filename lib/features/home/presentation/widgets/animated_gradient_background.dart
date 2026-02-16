import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../../../../core/config/app_theme.dart';

/// Yavaş hareket eden gradyan animasyon arka planı
class AnimatedGradientBackground extends StatefulWidget {
  final Widget child;

  const AnimatedGradientBackground({
    super.key,
    required this.child,
  });

  @override
  State<AnimatedGradientBackground> createState() =>
      _AnimatedGradientBackgroundState();
}

class _AnimatedGradientBackgroundState
    extends State<AnimatedGradientBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 20),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final value = _controller.value;
        final angle = value * 2 * math.pi;

        return Container(
          decoration: BoxDecoration(
            gradient: SweepGradient(
              center: Alignment(
                0.5 + 0.3 * math.cos(angle),
                0.5 + 0.3 * math.sin(angle),
              ),
              colors: [
                AppTheme.white,
                AppTheme.white,
                AppTheme.primaryRed.withOpacity(0.05),
                AppTheme.primaryRed.withOpacity(0.08),
                AppTheme.white,
                AppTheme.white,
              ],
              stops: const [0.0, 0.3, 0.4, 0.6, 0.7, 1.0],
            ),
          ),
          child: widget.child,
        );
      },
    );
  }
}







