import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:holidays/holidays.dart' show holidayReminders;
import 'package:integrations_database/integrations_database.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A folder picked once by the person, and the files in it.
abstract interface class BackupFolder {
  /// Opens the system folder picker; null when cancelled.
  Future<({String id, String name})?> pick();

  /// The folder's name, or null when the app can no longer use it.
  Future<String?> name(String id);

  Future<List<BackupFolderFile>> list(String id);
  Future<void> write(String id, String name, Uint8List bytes);
  Future<Uint8List> read(String id, String name);
  Future<void> delete(String id, String name);
}

@immutable
class BackupFolderFile {
  const BackupFolderFile(this.name, this.modified, [this.size = 0]);

  final String name;
  final DateTime modified;
  final int size;
}

/// [BackupFolder] through the app's native code: the Storage Access
/// Framework on Android, a security-scoped bookmark on iOS.
class MethodChannelBackupFolder implements BackupFolder {
  static const _channel = MethodChannel('dev.mixin27.mmcalendar/backup_folder');

  @override
  Future<({String id, String name})?> pick() async {
    final r = await _channel.invokeMapMethod<String, Object?>('pickFolder');
    if (r == null) return null;
    return (id: r['id']! as String, name: (r['name'] as String?) ?? '');
  }

  @override
  Future<String?> name(String id) async {
    try {
      return await _channel.invokeMethod<String>('folderName', {'id': id});
    } on PlatformException {
      return null;
    }
  }

  @override
  Future<List<BackupFolderFile>> list(String id) async {
    final rows =
        await _channel.invokeListMethod<Map<Object?, Object?>>('list', {
          'id': id,
        }) ??
        const [];
    return [
      for (final r in rows)
        BackupFolderFile(
          r['name']! as String,
          DateTime.fromMillisecondsSinceEpoch((r['modified'] as num).toInt()),
          (r['size'] as num?)?.toInt() ?? 0,
        ),
    ];
  }

  @override
  Future<void> write(String id, String name, Uint8List bytes) => _channel
      .invokeMethod<void>('write', {'id': id, 'name': name, 'bytes': bytes});

  @override
  Future<Uint8List> read(String id, String name) async =>
      (await _channel.invokeMethod<Uint8List>('read', {
        'id': id,
        'name': name,
      }))!;

  @override
  Future<void> delete(String id, String name) =>
      _channel.invokeMethod<void>('delete', {'id': id, 'name': name});
}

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
/// picked folder when one is due, checked when the app opens and comes
/// back to the front (the database can't be opened in the background).
/// The newest [keep] automatic files stay; older ones are deleted. Files
/// the person saved themselves are never touched.
class AutoBackup extends ChangeNotifier {
  AutoBackup({
    required SharedPreferences preferences,
    required BackupFolder folder,
    required Future<List<int>> Function() export,
    DateTime Function()? clock,
  }) : _prefs = preferences,
       _folder = folder,
       _export = export,
       _clock = clock ?? DateTime.now;

  /// The app's backup, as Back up now makes it.
  static Future<List<int>> exportApp(AppDatabase db) => AppBackup(
    db,
  ).export(settings: {'holidayReminders': ?holidayReminders?.toBackup()});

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
    await backUpNow();
    return true;
  }

  Future<void> setEnabled(bool on) async {
    await _prefs.setBool(_enabledKey, on);
    notifyListeners();
    if (on) await runIfDue();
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
