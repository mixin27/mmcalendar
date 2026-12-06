import 'dart:async';

import 'package:flutter/foundation.dart';

enum MeditationState { ready, running, paused, finished }

/// A meditation countdown that keeps time by the clock, so it stays right
/// while the app is in the background and its ticks pause.
///
/// It rings through [onBell] at the start, at each [interval] and at the
/// end; [onRunning] says when an end time is set ([at] non-null) or
/// cleared, for the app's end notification.
class MeditationTimer extends ChangeNotifier {
  MeditationTimer({
    this.onBell,
    this.onRunning,
    DateTime Function()? clock,
    this.tick = const Duration(seconds: 1),
  }) : _clock = clock ?? DateTime.now;

  final void Function()? onBell;
  final void Function(DateTime? at)? onRunning;
  final DateTime Function() _clock;
  final Duration tick;

  /// The bell rings this late at most: an end found later (the app was in
  /// the background) was already rung by the notification.
  static const lateBell = Duration(seconds: 3);

  var _state = MeditationState.ready;
  var _length = const Duration(minutes: 10);
  Duration? _interval;
  DateTime? _endsAt;
  Duration _left = const Duration(minutes: 10);
  int _intervalsRung = 0;
  Timer? _ticker;

  MeditationState get state => _state;
  Duration get length => _length;
  Duration? get interval => _interval;

  /// Time left, to the second.
  Duration get remaining {
    if (_state != MeditationState.running) return _left;
    final left = _endsAt!.difference(_clock());
    return left.isNegative ? Duration.zero : left;
  }

  /// Time sat so far.
  Duration get elapsed => _length - remaining;

  /// From 0 at the start to 1 at the end.
  double get progress => _length.inMilliseconds == 0
      ? 0
      : elapsed.inMilliseconds / _length.inMilliseconds;

  /// Whole minutes sat, for the Merit diary.
  int get minutesSat => (elapsed.inSeconds / 60).round();

  set length(Duration value) {
    if (_state != MeditationState.ready) return;
    _length = value;
    _left = value;
    notifyListeners();
  }

  set interval(Duration? value) {
    if (_state != MeditationState.ready) return;
    _interval = value;
    notifyListeners();
  }

  void start() {
    if (_state != MeditationState.ready) return;
    _intervalsRung = 0;
    onBell?.call();
    _run(_length);
  }

  void pause() {
    if (_state != MeditationState.running) return;
    _left = remaining;
    _state = MeditationState.paused;
    _ticker?.cancel();
    onRunning?.call(null);
    notifyListeners();
  }

  void resume() {
    if (_state != MeditationState.paused) return;
    _run(_left);
  }

  /// Ends the sit early; what was sat can still be logged.
  void stop() {
    if (_state == MeditationState.ready) return;
    final wasRunning = _state == MeditationState.running;
    _left = remaining;
    _ticker?.cancel();
    _state = MeditationState.finished;
    if (wasRunning) onRunning?.call(null);
    notifyListeners();
  }

  /// Back to [MeditationState.ready] at the same length.
  void reset() {
    final wasRunning = _state == MeditationState.running;
    _ticker?.cancel();
    _state = MeditationState.ready;
    _left = _length;
    _endsAt = null;
    if (wasRunning) onRunning?.call(null);
    notifyListeners();
  }

  void _run(Duration left) {
    _state = MeditationState.running;
    _endsAt = _clock().add(left);
    onRunning?.call(_endsAt);
    _ticker?.cancel();
    _ticker = Timer.periodic(tick, (_) => check());
    notifyListeners();
  }

  /// Rings due bells and ends the sit when the time is up; runs each tick.
  @visibleForTesting
  void check() {
    if (_state != MeditationState.running) return;
    final now = _clock();
    final interval = _interval;
    if (interval != null && interval > Duration.zero) {
      final due = elapsed.inMilliseconds ~/ interval.inMilliseconds;
      final total = (_length.inMilliseconds - 1) ~/ interval.inMilliseconds;
      if (due > _intervalsRung) {
        _intervalsRung = due;
        if (due <= total && remaining > Duration.zero) onBell?.call();
      }
    }
    if (!now.isBefore(_endsAt!)) {
      _ticker?.cancel();
      _left = Duration.zero;
      _state = MeditationState.finished;
      // The end notification rang if the app was away.
      if (now.difference(_endsAt!) <= lateBell) onBell?.call();
      onRunning?.call(null);
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _ticker?.cancel();
    if (_state == MeditationState.running) onRunning?.call(null);
    super.dispose();
  }
}
