import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'timer_alarm.g.dart';

/// Rings when a cooking timer is done, until it is silenced (DESIGN_SYSTEM.md
/// §10.3). An interface so tests run without the audio plugin.
abstract interface class TimerAlarm() {
  /// Starts the alarm sound and vibration, looping. Ringing again while it
  /// rings does nothing.
  Future<void> ring();

  /// Stops the alarm.
  Future<void> silence();
}

/// The alarm: a looping sound that plays even when the phone is on silent,
/// and a buzz with each loop.
@Riverpod(keepAlive: true)
TimerAlarm timerAlarm(Ref ref) {
  final alarm = _SoundTimerAlarm();
  ref.onDispose(alarm.dispose);
  return alarm;
}

// coverage:ignore-start
// Calls the audio and vibration plugins, which widget tests replace.
class _SoundTimerAlarm() implements TimerAlarm {
  /// How often the phone buzzes while ringing: once per loop of the sound.
  static const _buzzEvery = Duration(milliseconds: 1500);

  /// Plays through the silent switch and Do Not Disturb's media mute on
  /// iOS (the playback category), and on the alarm stream on Android, so
  /// a timer is heard with the ringer off (Tyler, 2026-12-09). Other
  /// audio, like a podcast, ducks under it instead of stopping.
  static final _context = AudioContext(
    // The default category, playback, is the one the silent switch
    // doesn't mute.
    iOS: AudioContextIOS(options: const {AVAudioSessionOptions.duckOthers}),
    android: const AudioContextAndroid(
      usageType: AndroidUsageType.alarm,
      contentType: AndroidContentType.sonification,
      audioFocus: AndroidAudioFocus.gainTransientMayDuck,
    ),
  );

  final _player = AudioPlayer();
  Timer? _buzz;

  @override
  Future<void> ring() async {
    if (_buzz != null) return;
    _buzz = Timer.periodic(_buzzEvery, (_) => HapticFeedback.vibrate());
    unawaited(HapticFeedback.vibrate());
    await _player.setAudioContext(_context);
    await _player.setReleaseMode(ReleaseMode.loop);
    await _player.play(AssetSource('sounds/timer_alarm.wav'));
  }

  @override
  Future<void> silence() async {
    _buzz?.cancel();
    _buzz = null;
    await _player.stop();
  }

  Future<void> dispose() async {
    _buzz?.cancel();
    await _player.dispose();
  }
}
// coverage:ignore-end
