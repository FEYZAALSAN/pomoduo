enum PomodoroState {
  idle,
  running,
  paused,
  completed,
  breakTime,
}

class PomodoroSession {
  final String id;
  final DateTime startTime;
  final DateTime? endTime;
  final int duration; // saniye cinsinden
  final PomodoroState state;
  final bool isBreak;

  PomodoroSession({
    required this.id,
    required this.startTime,
    this.endTime,
    required this.duration,
    this.state = PomodoroState.idle,
    this.isBreak = false,
  });

  PomodoroSession copyWith({
    String? id,
    DateTime? startTime,
    DateTime? endTime,
    int? duration,
    PomodoroState? state,
    bool? isBreak,
  }) {
    return PomodoroSession(
      id: id ?? this.id,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      duration: duration ?? this.duration,
      state: state ?? this.state,
      isBreak: isBreak ?? this.isBreak,
    );
  }
}








