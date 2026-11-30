/// A folder the person picks once, kept across launches, and the files in
/// it, for automatic backups. Registered in every engine, so it works from
/// the Workmanager background task too (except [BackupFolder.pick]).
library;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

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
  Future<Uint8List> read(String id, String name) async => (await _channel
      .invokeMethod<Uint8List>('read', {'id': id, 'name': name}))!;

  @override
  Future<void> delete(String id, String name) =>
      _channel.invokeMethod<void>('delete', {'id': id, 'name': name});
}
