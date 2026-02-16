import 'package:hive_flutter/hive_flutter.dart';
import '../../features/pomodoro/data/models/daily_record.dart';
import '../../features/pomodoro/data/models/daily_task.dart';
import '../../features/pomodoro/domain/models/daily_record_status.dart';
import '../../features/goals/data/models/goal.dart';
import '../../features/gamification/data/models/achievement.dart';
import '../../features/shop/data/models/shop_item.dart';
import '../../features/chain/domain/models/chain_goal.dart';

class DatabaseService {
  static Box<DailyRecord>? _dailyRecordsBox;
  static Box<DailyTask>? _dailyTasksBox;
  static Box<Goal>? _goalsBox;
  static Box<Achievement>? _achievementsBox;
  static Box? _userDataBox;
  static Box<ChainGoal>? _chainsBox;

  static Box<DailyRecord> get dailyRecordsBox {
    if (_dailyRecordsBox == null) {
      throw Exception('Database not initialized. Call initialize() first.');
    }
    return _dailyRecordsBox!;
  }

  static Box<ChainGoal> get chainsBox {
    if (_chainsBox == null) {
      throw Exception('Database not initialized. Call initialize() first.');
    }
    return _chainsBox!;
  }

  static Box<DailyTask> get dailyTasksBox {
    if (_dailyTasksBox == null) {
      throw Exception('Database not initialized. Call initialize() first.');
    }
    return _dailyTasksBox!;
  }

  static Box<Goal> get goalsBox {
    if (_goalsBox == null) {
      throw Exception('Database not initialized. Call initialize() first.');
    }
    return _goalsBox!;
  }

  static Box<Achievement> get achievementsBox {
    if (_achievementsBox == null) {
      throw Exception('Database not initialized. Call initialize() first.');
    }
    return _achievementsBox!;
  }

  static Box get userDataBox {
    if (_userDataBox == null) {
      throw Exception('Database not initialized. Call initialize() first.');
    }
    return _userDataBox!;
  }

  static Future<void> initialize() async {
    if (_dailyRecordsBox != null) {
      return; // Already initialized
    }

    // Hive'ı başlat
    await Hive.initFlutter();

    // Adapter'ları kaydet
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(DailyRecordAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(DailyRecordStatusAdapter());
    }
    if (!Hive.isAdapterRegistered(2)) {
      Hive.registerAdapter(DailyTaskAdapter());
    }
    if (!Hive.isAdapterRegistered(3)) {
      Hive.registerAdapter(GoalAdapter());
    }
    if (!Hive.isAdapterRegistered(4)) {
      Hive.registerAdapter(AchievementAdapter());
    }
    if (!Hive.isAdapterRegistered(5)) {
      Hive.registerAdapter(ShopItemAdapter());
    }
    if (!Hive.isAdapterRegistered(6)) {
      Hive.registerAdapter(ChainGoalAdapter());
    }

    _dailyRecordsBox = await Hive.openBox<DailyRecord>('daily_records');
    _dailyTasksBox = await Hive.openBox<DailyTask>('daily_tasks');
    _goalsBox = await Hive.openBox<Goal>('goals');
    _achievementsBox = await Hive.openBox<Achievement>('achievements');
    _userDataBox = await Hive.openBox('user_data');
    _chainsBox = await Hive.openBox<ChainGoal>('chains');
  }

  static Future<void> close() async {
    await _dailyRecordsBox?.close();
    await _dailyTasksBox?.close();
    await _goalsBox?.close();
    await _achievementsBox?.close();
    await _userDataBox?.close();
    await _chainsBox?.close();
    _dailyRecordsBox = null;
    _dailyTasksBox = null;
    _goalsBox = null;
    _achievementsBox = null;
    _userDataBox = null;
    _chainsBox = null;
  }
}
