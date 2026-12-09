import 'package:sousvite/features/cooking/application/timer_alarm.dart';

/// Records whether the alarm is ringing.
class FakeTimerAlarm() implements TimerAlarm {
  /// Whether the alarm is ringing right now.
  bool isRinging = false;

  /// How many times it started ringing.
  int rings = 0;

  @override
  Future<void> ring() async {
    if (!isRinging) rings++;
    isRinging = true;
  }

  @override
  Future<void> silence() async => isRinging = false;
}
