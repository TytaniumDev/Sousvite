// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'timer_alarm.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The alarm: a looping sound that plays even when the phone is on silent,
/// and a buzz with each loop.

@ProviderFor(timerAlarm)
final timerAlarmProvider = TimerAlarmProvider._();

/// The alarm: a looping sound that plays even when the phone is on silent,
/// and a buzz with each loop.

final class TimerAlarmProvider
    extends $FunctionalProvider<TimerAlarm, TimerAlarm, TimerAlarm>
    with $Provider<TimerAlarm> {
  /// The alarm: a looping sound that plays even when the phone is on silent,
  /// and a buzz with each loop.
  TimerAlarmProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'timerAlarmProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$timerAlarmHash();

  @$internal
  @override
  $ProviderElement<TimerAlarm> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  TimerAlarm create(Ref ref) {
    return timerAlarm(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TimerAlarm value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TimerAlarm>(value),
    );
  }
}

String _$timerAlarmHash() => r'b2c8019581822725e749aec4aa0d4eb077712c95';
