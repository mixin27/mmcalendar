import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:notes/notes.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:wakelock_plus/wakelock_plus.dart';

/// The meditation timer's bell: a bundled bell sound, an exact local
/// notification for the end when the app is in the background, and a
/// wake lock while the timer runs.
class AppMeditationBell implements MeditationBell {
  AppMeditationBell({FlutterLocalNotificationsPlugin? plugin})
    : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;
  final _player = AudioPlayer();

  /// Above the ids holiday reminders (1.5 billion plus up to 40 million)
  /// and below 2³¹; event ids are counted from 10 million per event.
  static const endId = 2100000000;

  /// Events' "cancel all" keeps notifications with this payload.
  static const payload = 'meditation_end';

  @override
  Future<void> ring() async {
    try {
      await _player.stop();
      await _player.play(AssetSource('sounds/bell.wav'));
    } catch (e) {
      debugPrint('Meditation bell did not ring: $e');
    }
  }

  @override
  Future<void> scheduleEnd(
    DateTime at, {
    required String title,
    required String body,
  }) async {
    try {
      await _plugin.cancel(id: endId);
      await _plugin.zonedSchedule(
        id: endId,
        title: title,
        body: body,
        scheduledDate: tz.TZDateTime.from(at, tz.local),
        notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails(
            'meditation_channel',
            'Meditation timer',
            channelDescription: 'The bell when a meditation sit ends',
            importance: Importance.high,
            priority: Priority.high,
            icon: '@mipmap/ic_launcher',
          ),
          iOS: DarwinNotificationDetails(
            presentAlert: true,
            presentSound: true,
            interruptionLevel: InterruptionLevel.timeSensitive,
          ),
          macOS: DarwinNotificationDetails(
            presentAlert: true,
            presentSound: true,
          ),
        ),
        // The end of a sit should be on time, not batched.
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        payload: payload,
      );
    } catch (e) {
      debugPrint('Meditation end not scheduled: $e');
    }
  }

  @override
  Future<void> cancelEnd() async {
    try {
      await _plugin.cancel(id: endId);
    } catch (_) {
      // No plugin (tests) or nothing scheduled.
    }
  }

  @override
  Future<void> keepScreenOn(bool on) async {
    try {
      await WakelockPlus.toggle(enable: on);
    } catch (_) {
      // Not supported here.
    }
  }
}
