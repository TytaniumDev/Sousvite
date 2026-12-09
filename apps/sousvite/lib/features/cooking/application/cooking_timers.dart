import 'dart:async';

import 'package:clock/clock.dart';
import 'package:domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sousvite/features/cooking/application/timer_alarm.dart';

part 'cooking_timers.g.dart';

/// A step timer that has been started: the step it is in and the
/// sentence it comes from (so the tray can say which timer it is), how
/// long it runs, when it started, and whether its time is up.
typedef RunningTimer = ({
  RecipeStepId stepId,
  String? sentence,
  Duration duration,
  DateTime startedAt,
  bool done,
});

/// The timers running while cooking [recipeId], by [timerKey]. Kept while
/// the app runs, so timers keep going on every step and after leaving
/// (DESIGN_SYSTEM.md §10.3).
///
/// When a timer's time is up it is marked done and the [TimerAlarm]
/// rings, until every done timer has been stopped.
@Riverpod(keepAlive: true)
class CookingTimers() extends _$CookingTimers {
  final _endings = <String, Timer>{};

  @override
  Map<String, RunningTimer> build(RecipeId recipeId) {
    ref.onDispose(() {
      for (final ending in _endings.values) {
        ending.cancel();
      }
      _endings.clear();
    });
    return const {};
  }

  /// Starts the timer [key] from [stepId], counting down [duration].
  /// [sentence] is the part of the step it comes from, or null.
  void start(
    String key, {
    required RecipeStepId stepId,
    required String? sentence,
    required Duration duration,
  }) {
    _endings[key]?.cancel();
    _endings[key] = Timer(duration, () => _finish(key));
    state = {
      ...state,
      key: (
        stepId: stepId,
        sentence: sentence,
        duration: duration,
        startedAt: clock.now(),
        done: false,
      ),
    };
  }

  /// Cancels the timer [key], or dismisses it once done. The alarm stops
  /// when no done timer is left.
  void stop(String key) {
    _endings.remove(key)?.cancel();
    state = {
      for (final MapEntry(key: k, :value) in state.entries)
        if (k != key) k: value,
    };
    if (!state.values.any((timer) => timer.done)) {
      unawaited(ref.read(timerAlarmProvider).silence());
    }
  }

  void _finish(String key) {
    _endings.remove(key);
    final timer = state[key];
    if (timer == null) return;
    state = {
      ...state,
      key: (
        stepId: timer.stepId,
        sentence: timer.sentence,
        duration: timer.duration,
        startedAt: timer.startedAt,
        done: true,
      ),
    };
    unawaited(ref.read(timerAlarmProvider).ring());
  }
}

/// The key of the [index]th timer found in [stepId].
String timerKey(RecipeStepId stepId, int index) => '${stepId.value}#$index';

/// When the timer [key] started, or null while it is idle. Only that
/// timer's chip rebuilds when it changes.
@riverpod
DateTime? timerStartedAt(Ref ref, RecipeId recipeId, String key) =>
    ref.watch(cookingTimersProvider(recipeId).select((t) => t[key]?.startedAt));

/// The key of the first timer whose time is up and that hasn't been
/// stopped, or null. Cooking mode shows it over everything.
@riverpod
String? doneTimerKey(Ref ref, RecipeId recipeId) => ref.watch(
  cookingTimersProvider(recipeId).select(
    (timers) => timers.entries.where((e) => e.value.done).firstOrNull?.key,
  ),
);
