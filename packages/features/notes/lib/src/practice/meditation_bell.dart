import 'package:get_it/get_it.dart';

/// The meditation timer's sounds and screen, set up by the app (an audio
/// player, local notifications and a wake lock), so this package needs
/// none of those plugins.
abstract interface class MeditationBell {
  /// Rings the bell once, now.
  Future<void> ring();

  /// A notification with the bell at [at], for when the app is in the
  /// background as the timer ends. Replaces any earlier one.
  Future<void> scheduleEnd(
    DateTime at, {
    required String title,
    required String body,
  });

  /// Cancels the notification [scheduleEnd] set.
  Future<void> cancelEnd();

  /// Keeps the screen on while the timer runs.
  Future<void> keepScreenOn(bool on);
}

/// The app's [MeditationBell], when registered.
MeditationBell? get meditationBell =>
    GetIt.instance.isRegistered<MeditationBell>()
    ? GetIt.instance<MeditationBell>()
    : null;
