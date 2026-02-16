import 'dart:async' as async;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../providers/pomodoro_provider.dart';
import '../providers/timer_state.dart';
import '../providers/today_record_provider.dart';
import '../providers/duration_provider.dart';
import '../../../../core/services/settings_service.dart';
import '../../../../core/services/notification_service.dart';
import '../../../settings/presentation/providers/settings_provider.dart';
import '../../data/services/daily_record_service.dart';
import '../../../gamification/presentation/providers/gamification_provider.dart';
import '../../../gamification/presentation/providers/currency_provider.dart';

part 'timer_provider.g.dart';

@riverpod
class TimerNotifier extends _$TimerNotifier {
  async.Timer? _timer;
  DateTime? _targetTime;

  @override
  TimerModel build() {
    ref.onDispose(() {
      _timer?.cancel();
      NotificationService().flutterLocalNotificationsPlugin.cancelAll();
    });
    
    final selectedDuration = ref.watch(selectedDurationProvider);
    final initialSeconds = selectedDuration * 60;
    
    return TimerModel(
      state: TimerState.idle,
      remainingSeconds: initialSeconds,
    );
  }

  void start() {
    if (state.state == TimerState.running || state.state == TimerState.breakRunning) return;
    
    int secondsToStart = state.remainingSeconds;
    if (state.state == TimerState.idle || state.state == TimerState.completed) {
      final selectedDuration = ref.read(selectedDurationProvider);
      secondsToStart = selectedDuration * 60;
    }
    
    if (state.state == TimerState.breakPaused) {
      state = state.copyWith(state: TimerState.breakRunning);
      _startTimer(state.remainingSeconds);
      return;
    }

    state = state.copyWith(
      state: TimerState.running,
      remainingSeconds: secondsToStart,
    );
    _startTimer(secondsToStart);
  }

  void pause() {
    if (state.state == TimerState.running) {
      state = state.copyWith(state: TimerState.paused);
      _stopTimer();
      return;
    }
    if (state.state == TimerState.breakRunning) {
      state = state.copyWith(state: TimerState.breakPaused);
      _stopTimer();
    }
  }

  void resume() {
    if (state.state == TimerState.paused) {
      state = state.copyWith(state: TimerState.running);
      _startTimer(state.remainingSeconds);
      return;
    }
    if (state.state == TimerState.breakPaused) {
      state = state.copyWith(state: TimerState.breakRunning);
      _startTimer(state.remainingSeconds);
    }
  }

  void reset() {
    final selectedDuration = ref.read(selectedDurationProvider);
    state = TimerModel(
      state: TimerState.idle,
      remainingSeconds: selectedDuration * 60,
    );
    _stopTimer();
  }

  void skipBreak() {
    final selectedDuration = ref.read(selectedDurationProvider);
    state = TimerModel(
      state: TimerState.idle,
      remainingSeconds: selectedDuration * 60,
    );
    _stopTimer();
  }

  void _startTimer(int seconds) {
    _stopTimer(); // Ensure no duplicates
    
    _targetTime = DateTime.now().add(Duration(seconds: seconds));
    
    // Schedule notification
    final isBreak = state.state == TimerState.breakRunning;
    _scheduleNotification(seconds, isBreak);

    _timer = async.Timer.periodic(
      const Duration(milliseconds: 500), // Check more frequently
      (timer) {
        if (_targetTime == null) {
          timer.cancel();
          return;
        }

        final now = DateTime.now();
        final remaining = _targetTime!.difference(now).inSeconds;
        
        // Update UI
        if (remaining >= 0) {
           state = state.copyWith(remainingSeconds: remaining);
        }

        if (remaining <= 0) {
          timer.cancel();
          _targetTime = null;
          
          if (isBreak) {
            state = TimerModel(
              state: TimerState.idle,
              remainingSeconds: ref.read(selectedDurationProvider) * 60,
            );
            _onBreakComplete();
          } else {
            state = state.copyWith(
              state: TimerState.completed,
              remainingSeconds: 0,
            );
            _onTimerComplete();
          }
        }
      },
    );
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
    _targetTime = null;
    NotificationService().flutterLocalNotificationsPlugin.cancel(id: 0); // Cancel timer notification
  }

  Future<void> _scheduleNotification(int seconds, bool isBreak) async {
    // Schedule local notification
    // Note: This relies on the NotificationService wrapper we created.
    // Since we need to schedule in the future, we might need to update NotificationService 
    // to support 'schedule' or use 'zonedSchedule'.
    // For now, let's assume we update NotificationService or use a delayed logic if strictly local.
    // BETTER: Use zonedSchedule in NotificationService.
    
    // Since I cannot change NotificationService in this single step efficiently without context switching too much,
    // I will use a delayed showing if the app is still alive, OR
    // actually, the proper way is to add `zonedSchedule` to `NotificationService`.
    // Let's assume I will update `NotificationService` next.
    
    // Placeholder for when we update the service:
    /*
    await NotificationService().scheduleNotification(
      id: 0,
      title: isBreak ? 'Mola Bitti!' : 'Odaklanma Tamamlandı!',
      body: isBreak ? 'Hadi tekrar çalışmaya!' : 'Harika iş çıkardın!',
      scheduledDate: DateTime.now().add(Duration(seconds: seconds)),
    );
    */
    
    // For now, trigger basic show if duration is short, but we REALLY need scheduled notifications.
    // I will leave this empty and implement `scheduleNotification` in the Service in the next step,
    // then come back to call it here? Use a temporary implementation or make the service call right now?
    
    // Let's rely on adding the method to the service class and calling it here.
    // Since I haven't added `scheduleNotification` to helper yet, I'll direct call the plugin if possible
    // or better, I will assume I'll fix the service in the next tool call and just use the method name I intend to create.
    
    await NotificationService().scheduleNotification(
        id: 0,
        title: isBreak ? 'Mola Bitti!' : 'Odaklanma Tamamlandı!',
        body: isBreak ? 'Hadi tekrar çalışmaya!' : 'Harika iş çıkardın!',
        seconds: seconds,
    );
  }

  Future<void> _onTimerComplete() async {
    try {
      final repository = ref.read(pomodoroRepositoryProvider);
      final service = DailyRecordService(repository);
      await service.incrementTodayPomodoro();
      ref.invalidate(todayRecordProvider);

      // Check for focus time achievements
      final currentTotalFocus = await service.getTotalFocusMinutes(); 
      final todayRecord = await service.getTodayRecord();

      ref.read(gamificationProvider.notifier).checkAchievements(
        totalFocusMinutes: currentTotalFocus,
        totalSessions: todayRecord.totalPomodoros,
      );

      // Earn coins based on duration
      final durationMinutes = ref.read(selectedDurationProvider);
      ref.read(currencyProvider.notifier).addCoins(durationMinutes);

    } catch (e) {
      print('Error updating daily record: $e');
    }

    final AppSettings settings = await ref.read(settingsNotifierProvider.future);
    if (settings.autoBreakEnabled) {
      final breakSeconds = settings.breakDurationMinutes * 60;
      state = state.copyWith(
        state: TimerState.breakRunning,
        remainingSeconds: breakSeconds,
      );
      _startTimer(breakSeconds);
    }
  }

  void _onBreakComplete() {
    // Mola bitti; UI'da snackbar göstermek için state idle kaldı
  }
}

