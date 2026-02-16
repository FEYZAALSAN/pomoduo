enum TimerState {
  idle,
  running,
  paused,
  completed,
  /// Mola sayacı çalışıyor (çalışma bitince otomatik başlar)
  breakRunning,
  /// Mola duraklatıldı
  breakPaused,
}

class TimerModel {
  final TimerState state;
  final int remainingSeconds;

  const TimerModel({
    required this.state,
    required this.remainingSeconds,
  });

  TimerModel copyWith({
    TimerState? state,
    int? remainingSeconds,
  }) {
    return TimerModel(
      state: state ?? this.state,
      remainingSeconds: remainingSeconds ?? this.remainingSeconds,
    );
  }
}








