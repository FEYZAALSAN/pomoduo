import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../providers/pomodoro_provider.dart';
import '../../data/services/daily_record_service.dart';
import '../../data/models/daily_record.dart';

part 'today_record_provider.g.dart';

@riverpod
Future<DailyRecord?> todayRecord(TodayRecordRef ref) async {
  final repository = ref.watch(pomodoroRepositoryProvider);
  final service = DailyRecordService(repository);
  return await service.getTodayRecord();
}








