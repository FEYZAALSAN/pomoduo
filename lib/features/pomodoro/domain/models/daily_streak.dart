class DailyStreak {
  final String id;
  final DateTime date;
  final int pomodoroCount;
  final bool isCompleted;

  DailyStreak({
    required this.id,
    required this.date,
    this.pomodoroCount = 0,
    this.isCompleted = false,
  });

  DailyStreak copyWith({
    String? id,
    DateTime? date,
    int? pomodoroCount,
    bool? isCompleted,
  }) {
    return DailyStreak(
      id: id ?? this.id,
      date: date ?? this.date,
      pomodoroCount: pomodoroCount ?? this.pomodoroCount,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}








