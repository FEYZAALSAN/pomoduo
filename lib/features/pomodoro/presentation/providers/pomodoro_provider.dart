import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/models/pomodoro_session.dart';
import '../../domain/repositories/pomodoro_repository.dart';
import '../../data/repositories/pomodoro_repository_impl.dart';
import '../../data/datasources/pomodoro_local_datasource.dart';

part 'pomodoro_provider.g.dart';

@riverpod
PomodoroRepository pomodoroRepository(PomodoroRepositoryRef ref) {
  // TODO: Initialize Isar database and pass it to the data source
  final dataSource = PomodoroLocalDataSourceImpl();
  return PomodoroRepositoryImpl(dataSource);
}

@riverpod
class PomodoroTimer extends _$PomodoroTimer {
  @override
  PomodoroSession build() {
    return PomodoroSession(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      startTime: DateTime.now(),
      duration: 25 * 60, // 25 dakika
      state: PomodoroState.idle,
    );
  }

  void start() {
    state = state.copyWith(state: PomodoroState.running);
  }

  void pause() {
    state = state.copyWith(state: PomodoroState.paused);
  }

  void reset() {
    state = state.copyWith(
      state: PomodoroState.idle,
      startTime: DateTime.now(),
    );
  }
}

