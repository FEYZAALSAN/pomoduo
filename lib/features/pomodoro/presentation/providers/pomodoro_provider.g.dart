// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pomodoro_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$pomodoroRepositoryHash() =>
    r'bbb30c3632b78a8dd570ef198b7b1b73529bc7fb';

/// See also [pomodoroRepository].
@ProviderFor(pomodoroRepository)
final pomodoroRepositoryProvider =
    AutoDisposeProvider<PomodoroRepository>.internal(
  pomodoroRepository,
  name: r'pomodoroRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$pomodoroRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef PomodoroRepositoryRef = AutoDisposeProviderRef<PomodoroRepository>;
String _$pomodoroTimerHash() => r'77eca20dd15926fa7ea0671bb0a2ace7a06aa1f2';

/// See also [PomodoroTimer].
@ProviderFor(PomodoroTimer)
final pomodoroTimerProvider =
    AutoDisposeNotifierProvider<PomodoroTimer, PomodoroSession>.internal(
  PomodoroTimer.new,
  name: r'pomodoroTimerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$pomodoroTimerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$PomodoroTimer = AutoDisposeNotifier<PomodoroSession>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
