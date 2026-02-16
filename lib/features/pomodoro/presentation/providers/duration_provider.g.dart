// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'duration_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$selectedDurationHash() => r'e03cbbddcbec5c69b4d4b43c3284805164236e74';

/// Seçilen pomodoro süresini tutan provider (dakika cinsinden)
/// Varsayılan: 25 dakika
/// Aralık: 1-60 dakika
///
/// Copied from [SelectedDuration].
@ProviderFor(SelectedDuration)
final selectedDurationProvider =
    AutoDisposeNotifierProvider<SelectedDuration, int>.internal(
  SelectedDuration.new,
  name: r'selectedDurationProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$selectedDurationHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$SelectedDuration = AutoDisposeNotifier<int>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
