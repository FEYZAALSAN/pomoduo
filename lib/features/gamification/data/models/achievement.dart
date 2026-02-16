import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

part 'achievement.g.dart';

@HiveType(typeId: 4)
class Achievement extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final int iconCodePoint;

  @HiveField(4)
  bool isUnlocked;

  @HiveField(5)
  final String conditionType; // 'focus_time', 'task_count', etc.

  @HiveField(6)
  final int conditionValue; 

  Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.iconCodePoint,
    this.isUnlocked = false,
    required this.conditionType,
    required this.conditionValue,
  });

  IconData get iconData => IconData(iconCodePoint, fontFamily: 'MaterialIcons');
}
