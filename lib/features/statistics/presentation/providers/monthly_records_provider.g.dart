// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'monthly_records_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$monthlyRecordsHash() => r'6eb43d1e4f76702ba034cb06fba66747884aa773';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// See also [monthlyRecords].
@ProviderFor(monthlyRecords)
const monthlyRecordsProvider = MonthlyRecordsFamily();

/// See also [monthlyRecords].
class MonthlyRecordsFamily
    extends Family<AsyncValue<Map<DateTime, DailyRecord>>> {
  /// See also [monthlyRecords].
  const MonthlyRecordsFamily();

  /// See also [monthlyRecords].
  MonthlyRecordsProvider call(
    DateTime month,
  ) {
    return MonthlyRecordsProvider(
      month,
    );
  }

  @override
  MonthlyRecordsProvider getProviderOverride(
    covariant MonthlyRecordsProvider provider,
  ) {
    return call(
      provider.month,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'monthlyRecordsProvider';
}

/// See also [monthlyRecords].
class MonthlyRecordsProvider
    extends AutoDisposeFutureProvider<Map<DateTime, DailyRecord>> {
  /// See also [monthlyRecords].
  MonthlyRecordsProvider(
    DateTime month,
  ) : this._internal(
          (ref) => monthlyRecords(
            ref as MonthlyRecordsRef,
            month,
          ),
          from: monthlyRecordsProvider,
          name: r'monthlyRecordsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$monthlyRecordsHash,
          dependencies: MonthlyRecordsFamily._dependencies,
          allTransitiveDependencies:
              MonthlyRecordsFamily._allTransitiveDependencies,
          month: month,
        );

  MonthlyRecordsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.month,
  }) : super.internal();

  final DateTime month;

  @override
  Override overrideWith(
    FutureOr<Map<DateTime, DailyRecord>> Function(MonthlyRecordsRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: MonthlyRecordsProvider._internal(
        (ref) => create(ref as MonthlyRecordsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        month: month,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<Map<DateTime, DailyRecord>> createElement() {
    return _MonthlyRecordsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is MonthlyRecordsProvider && other.month == month;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, month.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin MonthlyRecordsRef
    on AutoDisposeFutureProviderRef<Map<DateTime, DailyRecord>> {
  /// The parameter `month` of this provider.
  DateTime get month;
}

class _MonthlyRecordsProviderElement
    extends AutoDisposeFutureProviderElement<Map<DateTime, DailyRecord>>
    with MonthlyRecordsRef {
  _MonthlyRecordsProviderElement(super.provider);

  @override
  DateTime get month => (origin as MonthlyRecordsProvider).month;
}

String _$monthlyFocusTimeHash() => r'3e317dfbc2776cf03e87010069936a02f7444d1c';

/// See also [monthlyFocusTime].
@ProviderFor(monthlyFocusTime)
const monthlyFocusTimeProvider = MonthlyFocusTimeFamily();

/// See also [monthlyFocusTime].
class MonthlyFocusTimeFamily extends Family<AsyncValue<int>> {
  /// See also [monthlyFocusTime].
  const MonthlyFocusTimeFamily();

  /// See also [monthlyFocusTime].
  MonthlyFocusTimeProvider call(
    DateTime month,
  ) {
    return MonthlyFocusTimeProvider(
      month,
    );
  }

  @override
  MonthlyFocusTimeProvider getProviderOverride(
    covariant MonthlyFocusTimeProvider provider,
  ) {
    return call(
      provider.month,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'monthlyFocusTimeProvider';
}

/// See also [monthlyFocusTime].
class MonthlyFocusTimeProvider extends AutoDisposeFutureProvider<int> {
  /// See also [monthlyFocusTime].
  MonthlyFocusTimeProvider(
    DateTime month,
  ) : this._internal(
          (ref) => monthlyFocusTime(
            ref as MonthlyFocusTimeRef,
            month,
          ),
          from: monthlyFocusTimeProvider,
          name: r'monthlyFocusTimeProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$monthlyFocusTimeHash,
          dependencies: MonthlyFocusTimeFamily._dependencies,
          allTransitiveDependencies:
              MonthlyFocusTimeFamily._allTransitiveDependencies,
          month: month,
        );

  MonthlyFocusTimeProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.month,
  }) : super.internal();

  final DateTime month;

  @override
  Override overrideWith(
    FutureOr<int> Function(MonthlyFocusTimeRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: MonthlyFocusTimeProvider._internal(
        (ref) => create(ref as MonthlyFocusTimeRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        month: month,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<int> createElement() {
    return _MonthlyFocusTimeProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is MonthlyFocusTimeProvider && other.month == month;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, month.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin MonthlyFocusTimeRef on AutoDisposeFutureProviderRef<int> {
  /// The parameter `month` of this provider.
  DateTime get month;
}

class _MonthlyFocusTimeProviderElement
    extends AutoDisposeFutureProviderElement<int> with MonthlyFocusTimeRef {
  _MonthlyFocusTimeProviderElement(super.provider);

  @override
  DateTime get month => (origin as MonthlyFocusTimeProvider).month;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
