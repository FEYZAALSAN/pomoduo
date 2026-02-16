import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../providers/timer_provider.dart';
import '../providers/timer_state.dart';
import '../../../../core/config/app_theme.dart';

part 'focus_pet_provider.g.dart';

/// Focus Pet'in ikonunu döndüren provider
@riverpod
IconData focusPetIcon(FocusPetIconRef ref) {
  final timerState = ref.watch(timerNotifierProvider);
  
  switch (timerState.state) {
    case TimerState.idle:
      return Icons.spa; // Hazır
    case TimerState.running:
      return Icons.self_improvement; // Odaklanıyor
    case TimerState.paused:
      return Icons.pause_circle_outline; // Bekliyor
    case TimerState.completed:
      return Icons.check_circle_outline; // Tamamlandı
    case TimerState.breakRunning:
      return Icons.coffee; // Mola
    case TimerState.breakPaused:
      return Icons.coffee_outlined; // Mola duraklatıldı
  }
}

/// Focus Pet'in rengini döndüren provider (animasyon için)
@riverpod
Color focusPetColor(FocusPetColorRef ref) {
  final timerState = ref.watch(timerNotifierProvider);
  
  switch (timerState.state) {
    case TimerState.idle:
      return AppTheme.textDark; // Siyah/Gri
    case TimerState.running:
      return AppTheme.primaryRed; // Kırmızı
    case TimerState.paused:
      return AppTheme.textLight; // Açık gri
    case TimerState.completed:
      return Colors.green[400]!; // Yeşil
    case TimerState.breakRunning:
      return Colors.brown[400]!; // Mola
    case TimerState.breakPaused:
      return Colors.brown[300]!; // Mola duraklatıldı
  }
}

