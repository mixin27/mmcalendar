import 'package:backup_folder/backup_folder.dart';
import 'package:flutter/foundation.dart';
import 'package:holidays/holidays.dart' show HolidayReminders, holidayReminders;
import 'package:integrations_database/integrations_database.dart';
import 'package:shared_preferences/shared_preferences.dart';

export 'package:backup_folder/backup_folder.dart';

/// How often an automatic backup is made.
enum AutoBackupFrequency {
  weekly(Duration(days: 7)),
  monthly(Duration(days: 30));

  const AutoBackupFrequency(this.every);
  final Duration every;

  static AutoBackupFrequency parse(String? name) =>
      values.firstWhere((f) => f.name == name, orElse: () => weekly);
}

/// Settings › Backup › Back up automatically: a backup file written to the
/// picked folder when one is due, checked by the daily background task
/// ([runInBackground]) and when the app opens or comes back to the front.
/// The newest [keep] automatic files stay; older ones are deleted. Files
/// the person saved themselves are never touched.
class AutoBackup extends ChangeNotifier {
  AutoBackup({
    required SharedPreferences preferences,
    required BackupFolder folder,
    required Future<List<int>> Function() export,
    DateTime Function()? clock,
    this.scheduleDaily,
  }) : _prefs = preferences,
       _folder = folder,
       _export = export,
       _clock = clock ?? DateTime.now;

  /// From the daily Workmanager task: writes a backup when one is due,
  /// opening the database only then. Never throws.
  static Future<void> runInBackground({BackupFolder? folder}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      // The app may have changed the settings since this isolate started.
      await prefs.reload();
      final backupFolder = folder ?? MethodChannelBackupFolder();
      AppDatabase? db;
      // The reminder choices, read from the same settings the app keeps
      // them in (the app's HolidayReminders isn't set up here).
      final reminders = HolidayReminders(
        preferences: prefs,
        requestPermission: () async => false,
      );
      final auto = AutoBackup(
        preferences: prefs,
        folder: backupFolder,
        export: () => exportApp(
          db ??= AppDatabase(),
          reminderChoices: reminders.toBackup(),
        ),
      );
      try {
        await auto.runIfDue();
      } finally {
        await db?.close();
      }
    } on Object catch (e) {
      debugPrint('Background backup failed: $e');
    }
  }

  /// The app's backup, as Back up now makes it.
  /// [reminderChoices] are the holiday reminder settings; the app's own
  /// when null.
  static Future<List<int>> exportApp(
    AppDatabase db, {
    Map<String, Object?>? reminderChoices,
  }) => AppBackup(db).export(
    settings: {
      'holidayReminders': ?(reminderChoices ?? holidayReminders?.toBackup()),
    },
  );

  /// Automatic files start with this; the date and time follow.
  static const prefix = 'myanmar-calendar-auto-';
  static const keep = 5;

  static const _enabledKey = 'auto_backup_enabled';
  static const _frequencyKey = 'auto_backup_frequency';
  static const _folderIdKey = 'auto_backup_folder_id';
  static const _folderNameKey = 'auto_backup_folder_name';
  static const _lastKey = 'auto_backup_last';
  static const _failedKey = 'auto_backup_failed';

  final SharedPreferences _prefs;
  final BackupFolder _folder;
  final Future<List<int>> Function() _export;
  final DateTime Function() _clock;
  bool _running = false;

  /// Makes sure the daily background task is scheduled (the one the
  /// widgets use too); called when backups are on.
  final Future<void> Function()? scheduleDaily;

  /// Schedules the daily background task when backups are on. Never
  /// throws.
  Future<void> ensureScheduled() async {
    if (!enabled || folderId == null) return;
    try {
      await scheduleDaily?.call();
    } on Object catch (e) {
      debugPrint('Could not schedule background backups: $e');
    }
  }

  bool get enabled => _prefs.getBool(_enabledKey) ?? false;
  AutoBackupFrequency get frequency =>
      AutoBackupFrequency.parse(_prefs.getString(_frequencyKey));
  String? get folderId => _prefs.getString(_folderIdKey);
  String? get folderName => _prefs.getString(_folderNameKey);

  /// When the last automatic backup was written.
  DateTime? get last => DateTime.tryParse(_prefs.getString(_lastKey) ?? '');

  /// The last attempt failed, usually because the folder can't be used any
  /// more; picking it again fixes that.
  bool get failed => _prefs.getBool(_failedKey) ?? false;

  bool get due {
    if (!enabled || folderId == null) return false;
    final at = last;
    return at == null || !_clock().isBefore(at.add(frequency.every));
  }

  /// Asks for a folder; turns automatic backups on and makes the first one
  /// when one is picked. False when cancelled.
  Future<bool> chooseFolder() async {
    final picked = await _folder.pick();
    if (picked == null) return false;
    await _prefs.setString(_folderIdKey, picked.id);
    await _prefs.setString(_folderNameKey, picked.name);
    await _prefs.setBool(_enabledKey, true);
    await _prefs.setBool(_failedKey, false);
    notifyListeners();
    await ensureScheduled();
    await backUpNow();
    return true;
  }

  Future<void> setEnabled(bool on) async {
    await _prefs.setBool(_enabledKey, on);
    notifyListeners();
    if (on) {
      await ensureScheduled();
      await runIfDue();
    }
  }

  Future<void> setFrequency(AutoBackupFrequency value) async {
    await _prefs.setString(_frequencyKey, value.name);
    notifyListeners();
  }

  /// Writes a backup when one is due. Never throws.
  Future<void> runIfDue() async {
    if (due) await backUpNow();
  }

  /// Writes a backup to the folder now and trims old automatic ones.
  /// True when it was written. Never throws.
  Future<bool> backUpNow() async {
    final id = folderId;
    if (id == null || _running) return false;
    _running = true;
    try {
      final now = _clock();
      final bytes = Uint8List.fromList(await _export());
      await _folder.write(id, fileName(now), bytes);
      final autos = await automaticFiles();
      for (final old in autos.skip(keep)) {
        await _folder.delete(id, old.name);
      }
      await _prefs.setString(_lastKey, now.toIso8601String());
      await _prefs.setBool(_failedKey, false);
      return true;
    } on Object catch (e) {
      debugPrint('Automatic backup failed: $e');
      await _prefs.setBool(_failedKey, true);
      return false;
    } finally {
      _running = false;
      notifyListeners();
    }
  }

  /// The automatic backups in the folder, newest first.
  Future<List<BackupFolderFile>> automaticFiles() async {
    final id = folderId;
    if (id == null) return const [];
    final files = [
      for (final f in await _folder.list(id))
        if (f.name.startsWith(prefix) &&
            f.name.endsWith('.${AppBackup.extension}'))
          f,
    ];
    // The name holds the time it was made; it sorts like the time.
    return files..sort((a, b) => b.name.compareTo(a.name));
  }

  Future<Uint8List> read(BackupFolderFile file) =>
      _folder.read(folderId!, file.name);

  /// `myanmar-calendar-auto-2026-12-01-0930.mmcbackup`.
  static String fileName(DateTime at) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '$prefix${at.year}-${two(at.month)}-${two(at.day)}-'
        '${two(at.hour)}${two(at.minute)}.${AppBackup.extension}';
  }
}
