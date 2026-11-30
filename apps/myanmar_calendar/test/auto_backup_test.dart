import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:mmcalendar/services/auto_backup.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A folder in memory; [broken] makes every call fail, like a folder the
/// app lost access to.
class _FakeFolder implements BackupFolder {
  final files = <String, Uint8List>{};
  final times = <String, DateTime>{};
  bool broken = false;
  ({String id, String name})? picked = (id: 'tree://backups', name: 'Backups');

  void _check() {
    if (broken) throw StateError('no access');
  }

  @override
  Future<({String id, String name})?> pick() async => picked;

  @override
  Future<String?> name(String id) async => broken ? null : 'Backups';

  @override
  Future<List<BackupFolderFile>> list(String id) async {
    _check();
    return [for (final n in files.keys) BackupFolderFile(n, times[n]!)];
  }

  @override
  Future<void> write(String id, String name, Uint8List bytes) async {
    _check();
    files[name] = bytes;
    times[name] = DateTime(2000);
  }

  @override
  Future<Uint8List> read(String id, String name) async {
    _check();
    return files[name]!;
  }

  @override
  Future<void> delete(String id, String name) async {
    _check();
    files.remove(name);
  }
}

void main() {
  late _FakeFolder folder;
  late DateTime now;
  late AutoBackup auto;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    folder = _FakeFolder();
    now = DateTime(2026, 12, 1, 9, 30);
    auto = AutoBackup(
      preferences: await SharedPreferences.getInstance(),
      folder: folder,
      export: () async => [1, 2, 3],
      clock: () => now,
    );
  });

  test(
    'off until a folder is chosen; choosing makes the first backup',
    () async {
      expect(auto.enabled, isFalse);
      expect(auto.due, isFalse);
      expect(await auto.chooseFolder(), isTrue);
      expect(auto.enabled, isTrue);
      expect(auto.folderName, 'Backups');
      expect(folder.files.keys, [
        'myanmar-calendar-auto-2026-12-01-0930.mmcbackup',
      ]);
      expect(auto.last, now);
      expect(auto.due, isFalse);
    },
  );

  test('cancelling the picker changes nothing', () async {
    folder.picked = null;
    expect(await auto.chooseFolder(), isFalse);
    expect(auto.enabled, isFalse);
    expect(folder.files, isEmpty);
  });

  test('due again after a week, or a month when monthly', () async {
    await auto.chooseFolder();
    now = now.add(const Duration(days: 6));
    expect(auto.due, isFalse);
    now = now.add(const Duration(days: 1));
    expect(auto.due, isTrue);
    await auto.setFrequency(AutoBackupFrequency.monthly);
    expect(auto.due, isFalse);
    now = DateTime(2026, 12, 31, 9, 30);
    expect(auto.due, isTrue);
    await auto.runIfDue();
    expect(folder.files, hasLength(2));
    expect(auto.due, isFalse);
  });

  test(
    'keeps the newest five automatic files, never the person\'s own',
    () async {
      folder.files['my-own.mmcbackup'] = Uint8List(0);
      folder.times['my-own.mmcbackup'] = DateTime(2000);
      await auto.chooseFolder();
      for (var i = 1; i <= 6; i++) {
        now = now.add(const Duration(days: 7));
        await auto.runIfDue();
      }
      final autos = await auto.automaticFiles();
      expect(autos, hasLength(5));
      expect(autos.first.name, AutoBackup.fileName(now));
      expect(folder.files.containsKey('my-own.mmcbackup'), isTrue);
      expect(
        folder.files.containsKey(
          'myanmar-calendar-auto-2026-12-01-0930.mmcbackup',
        ),
        isFalse,
      );
      expect(await auto.read(autos.first), [1, 2, 3]);
    },
  );

  test(
    'a lost folder is remembered as failed and fixed by choosing again',
    () async {
      await auto.chooseFolder();
      folder.broken = true;
      now = now.add(const Duration(days: 8));
      await auto.runIfDue();
      expect(auto.failed, isTrue);
      expect(auto.due, isTrue);
      folder.broken = false;
      await auto.chooseFolder();
      expect(auto.failed, isFalse);
      expect(auto.due, isFalse);
    },
  );

  test('turned off, nothing is written', () async {
    await auto.chooseFolder();
    await auto.setEnabled(false);
    now = now.add(const Duration(days: 30));
    await auto.runIfDue();
    expect(folder.files, hasLength(1));
  });
}
