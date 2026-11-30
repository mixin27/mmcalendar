import 'package:backup_folder/backup_folder.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('dev.mixin27.mmcalendar/backup_folder');
  final calls = <MethodCall>[];
  final folder = MethodChannelBackupFolder();

  setUp(() {
    calls.clear();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          calls.add(call);
          return switch (call.method) {
            'pickFolder' => {'id': 'tree://x', 'name': 'Backups'},
            'folderName' => throw PlatformException(code: 'no_access'),
            'list' => [
              {'name': 'a.mmcbackup', 'modified': 1767225600000, 'size': 12},
            ],
            'read' => Uint8List.fromList([1, 2]),
            _ => null,
          };
        });
  });

  test('pick, list, read, write and delete pass the folder id', () async {
    expect(await folder.pick(), (id: 'tree://x', name: 'Backups'));
    final files = await folder.list('tree://x');
    expect(files.single.name, 'a.mmcbackup');
    expect(files.single.size, 12);
    expect(
      files.single.modified,
      DateTime.fromMillisecondsSinceEpoch(1767225600000),
    );
    expect(await folder.read('tree://x', 'a.mmcbackup'), [1, 2]);
    await folder.write('tree://x', 'b.mmcbackup', Uint8List.fromList([3]));
    await folder.delete('tree://x', 'a.mmcbackup');
    expect(calls.map((c) => c.method), [
      'pickFolder',
      'list',
      'read',
      'write',
      'delete',
    ]);
    expect(calls[3].arguments, {
      'id': 'tree://x',
      'name': 'b.mmcbackup',
      'bytes': Uint8List.fromList([3]),
    });
  });

  test('a folder the app lost has no name', () async {
    expect(await folder.name('tree://x'), isNull);
  });
}
