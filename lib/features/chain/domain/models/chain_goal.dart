import 'package:hive/hive.dart';

part 'chain_goal.g.dart';

@HiveType(typeId: 6) // Ensure this ID is unique in DatabaseService
class ChainGoal extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  int totalDays;

  @HiveField(3)
  final DateTime startDate;

  @HiveField(4)
  List<DateTime> completedDates;

  ChainGoal({
    required this.id,
    required this.title,
    required this.totalDays,
    required this.startDate,
    this.completedDates = const [],
  });

  bool isDayCompleted(DateTime date) {
    return completedDates.any((d) => 
      d.year == date.year && 
      d.month == date.month && 
      d.day == date.day
    );
  }

  Future<void> toggleDay(DateTime date) async {
    if (isDayCompleted(date)) {
      completedDates.removeWhere((d) => 
        d.year == date.year && 
        d.month == date.month && 
        d.day == date.day
      );
    } else {
      completedDates.add(date);
    }
    await save(); // Auto-save since it extends HiveObject
  }

  int get currentStreak {
    // Basic streak calculation
    int streak = 0;
    final today = DateTime.now();
    // Check backwards from today or yesterday
    // allow verifying today
    DateTime checkDate = today;
    
    // If today is not done yet, check from yesterday to see current ongoing streak
    if (!isDayCompleted(today)) {
       checkDate = today.subtract(const Duration(days: 1));
    }

    while (isDayCompleted(checkDate)) {
      streak++;
      checkDate = checkDate.subtract(const Duration(days: 1));
    }
    return streak;
  }
}
