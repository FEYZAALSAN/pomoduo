import 'package:hive/hive.dart';

part 'goal.g.dart';

@HiveType(typeId: 3)
class Goal extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final int targetMinutes;

  @HiveField(3)
  int currentMinutes;

  @HiveField(4)
  bool isCompleted;

  @HiveField(5)
  final DateTime createdAt;

  Goal({
    required this.id,
    required this.title,
    required this.targetMinutes,
    this.currentMinutes = 0,
    this.isCompleted = false,
    required this.createdAt,
  });

  double get progress => (currentMinutes / targetMinutes).clamp(0.0, 1.0);
}
