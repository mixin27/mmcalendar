import 'dart:convert';

import 'package:events/events.dart' show SmartNotificationScheduler;
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:holidays/holidays.dart';
import 'package:integrations_database/integrations_database.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_core/shared_core.dart';
import 'package:shared_localizations/shared_localizations.dart';
import 'package:shared_ui_kit/shared_ui_kit.dart';

import '../../services/auto_backup.dart';

/// Saves a file: the share sheet on phones (Files, Drive, iCloud...), a
/// save dialog or a download elsewhere.
typedef BackupFileSaver =
    Future<void> Function(Uint8List bytes, String name, String mimeType);

/// Lets the user pick a file with [extension]; null when they cancel.
typedef BackupFilePicker = Future<Uint8List?> Function(String extension);

/// Settings › Privacy & Data › Backup and restore: one file with events,
/// categories, notes, custom holidays and holiday reminder choices; restore
/// by merging or replacing; and events to and from .ics calendar files.
class BackupPage extends StatefulWidget {
  const BackupPage({
    super.key,
    this.database,
    this.saveFile,
    this.pickFile,
    this.today,
    this.autoBackup,
  });

  /// The app database when null.
  final AppDatabase? database;
  final BackupFileSaver? saveFile;
  final BackupFilePicker? pickFile;

  /// For file names; now when null.
  final DateTime? today;

  /// The app's automatic backups when null (none on the web).
  final AutoBackup? autoBackup;

  @override
  State<BackupPage> createState() => _BackupPageState();
}

class _BackupPageState extends State<BackupPage> {
  bool _busy = false;

  AppDatabase get _db => widget.database ?? GetIt.instance<AppDatabase>();

  AutoBackup? get _auto =>
      widget.autoBackup ??
      (GetIt.instance.isRegistered<AutoBackup>()
          ? GetIt.instance<AutoBackup>()
          : null);

  static bool get _phone =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  Future<void> _save(Uint8List bytes, String name, String mimeType) async {
    if (widget.saveFile case final save?) return save(bytes, name, mimeType);
    if (_phone) {
      await SharePlus.instance.share(
        ShareParams(
          subject: name,
          files: [XFile.fromData(bytes, mimeType: mimeType, name: name)],
          fileNameOverrides: [name],
        ),
      );
    } else {
      await FilePicker.platform.saveFile(fileName: name, bytes: bytes);
    }
  }

  Future<Uint8List?> _pick(String extension) async {
    if (widget.pickFile case final pick?) return pick(extension);
    // Phone pickers can't filter by an unregistered extension.
    final result = await FilePicker.platform.pickFiles(
      type: _phone ? FileType.any : FileType.custom,
      allowedExtensions: _phone ? null : [extension],
      withData: true,
    );
    return result?.files.single.bytes;
  }

  String get _stamp {
    final d = widget.today ?? DateTime.now();
    String two(int n) => n.toString().padLeft(2, '0');
    return '${d.year}-${two(d.month)}-${two(d.day)}';
  }

  Future<void> _run(Future<void> Function() task) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await task();
    } on BackupFormatException catch (e) {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context)!;
      context.showToast(
        e.newerVersion ? l10n.backupNewer : l10n.backupNotABackup,
        kind: AppToastKind.error,
      );
    } on Object catch (e) {
      debugPrint('Backup failed: $e');
      if (mounted) {
        context.showToast(
          AppLocalizations.of(context)!.backupFailed,
          kind: AppToastKind.error,
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _backUp() => _run(() async {
    final bytes = await AppBackup(
      _db,
    ).export(settings: {'holidayReminders': ?holidayReminders?.toBackup()});
    await _save(
      Uint8List.fromList(bytes),
      'myanmar-calendar-$_stamp.${AppBackup.extension}',
      'application/json',
    );
  });

  Future<void> _exportIcs() => _run(() async {
    final ics = await EventsIcs.fromDatabase(_db);
    await _save(
      Uint8List.fromList(utf8.encode(ics)),
      'myanmar-calendar-events-$_stamp.${EventsIcs.extension}',
      EventsIcs.mimeType,
    );
  });

  Future<void> _restore() => _run(() async {
    final bytes = await _pick(AppBackup.extension);
    if (bytes == null || !mounted) return;
    await _restoreBytes(bytes);
  });

  /// Lists the automatic backups in the folder, newest first; the one
  /// picked is restored like any backup file.
  Future<void> _restoreAutomatic(AutoBackup auto) async {
    if (_busy) return;
    final List<BackupFolderFile> files;
    try {
      files = await auto.automaticFiles();
    } on Object {
      if (mounted) {
        context.showToast(
          AppLocalizations.of(context)!.autoBackupFailed,
          kind: AppToastKind.error,
        );
      }
      return;
    }
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    if (files.isEmpty) {
      context.showToast(l10n.autoBackupNone);
      return;
    }
    final format = context.calendarFormat;
    final picked = await showAppSheet<BackupFolderFile>(
      context: context,
      title: l10n.autoBackupRestore,
      cancelLabel: l10n.cancel,
      useRootNavigator: true,
      builder: (sheetContext) => SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        child: AppGroup(
          children: [
            for (final f in files)
              AppRow(
                key: ValueKey('auto-backup-${f.name}'),
                icon: AppIcons.backup,
                iconColor: const Color(0xFF4C5BD4),
                title: _when(format, _madeAt(f)),
                subtitle: f.name,
                chevron: true,
                onTap: () => Navigator.of(sheetContext).pop(f),
              ),
          ],
        ),
      ),
    );
    if (picked == null || !mounted) return;
    await _run(() async => _restoreBytes(await auto.read(picked)));
  }

  /// When an automatic file was made: from its name, else its date.
  static DateTime _madeAt(BackupFolderFile f) {
    final m = RegExp(
      r'(\d{4})-(\d{2})-(\d{2})-(\d{2})(\d{2})',
    ).firstMatch(f.name);
    if (m == null) return f.modified;
    final [y, mo, d, h, mi] = [
      for (var i = 1; i <= 5; i++) int.parse(m.group(i)!),
    ];
    return DateTime(y, mo, d, h, mi);
  }

  String _when(CalendarFormat format, DateTime d) =>
      '${format.dayMonth(d)} ${format.westernNumber(d.year)} · '
      '${TimeOfDay.fromDateTime(d).format(context)}';

  Future<void> _restoreBytes(Uint8List bytes) async {
    final file = AppBackup.read(bytes);
    final replace = await _askHow(file);
    if (replace == null || !mounted) return;
    final l10n = AppLocalizations.of(context)!;
    if (replace &&
        !await showAppConfirm(
          context: context,
          title: l10n.backupReplaceConfirm,
          confirmLabel: l10n.backupReplace,
          cancelLabel: l10n.cancel,
          destructive: true,
        )) {
      return;
    }
    await AppBackup(_db).restore(file, replace: replace);
    if (file.settings['holidayReminders'] case final Map<String, Object?> r) {
      await holidayReminders?.restoreBackup(r);
    }
    final getIt = GetIt.instance;
    if (getIt.isRegistered<SmartNotificationScheduler>()) {
      await getIt<SmartNotificationScheduler>().rescheduleAllNotifications();
    }
    if (mounted) {
      context.showToast(l10n.backupRestored, kind: AppToastKind.success);
    }
  }

  /// Adds the events of an .ics file from another calendar.
  Future<void> _importIcs() => _run(() async {
    final bytes = await _pick(EventsIcs.extension);
    if (bytes == null || !mounted) return;
    final l10n = AppLocalizations.of(context)!;
    final IcsCalendar calendar;
    try {
      calendar = IcsImport.parse(utf8.decode(bytes, allowMalformed: true));
    } on FormatException {
      context.showToast(l10n.icsNotACalendar, kind: AppToastKind.error);
      return;
    }
    if (calendar.events.isEmpty) {
      context.showToast(l10n.icsNoEvents, kind: AppToastKind.error);
      return;
    }
    final notes = [
      if (calendar.simplified > 0) l10n.icsSimplified(calendar.simplified),
      if (calendar.skipped > 0) l10n.icsSkipped(calendar.skipped),
    ];
    final yes = await showAppConfirm(
      context: context,
      title: l10n.icsImportQuestion(calendar.events.length),
      message: notes.isEmpty ? null : notes.join('\n'),
      confirmLabel: l10n.icsImportConfirm,
      cancelLabel: l10n.cancel,
    );
    if (!yes) return;
    final added = await IcsImport.importInto(_db, calendar);
    final getIt = GetIt.instance;
    if (getIt.isRegistered<SmartNotificationScheduler>()) {
      await getIt<SmartNotificationScheduler>().rescheduleAllNotifications();
    }
    if (mounted) {
      context.showToast(l10n.icsImported(added), kind: AppToastKind.success);
    }
  });

  /// Shows what [file] holds; true to replace, false to merge, null to
  /// cancel.
  Future<bool?> _askHow(BackupFile file) {
    final l10n = AppLocalizations.of(context)!;
    final format = context.calendarFormat;
    final s = file.summary;
    String n(int v) => context.uiNumber(v);
    return showAppSheet<bool>(
      context: context,
      title: l10n.backupRestoreTitle,
      cancelLabel: l10n.cancel,
      useRootNavigator: true,
      builder: (sheetContext) => SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppGroup(
              footer: l10n.backupMadeOn(
                '${format.dayMonth(file.createdAt)} '
                '${format.westernNumber(file.createdAt.year)}',
              ),
              children: [
                AppRow(title: l10n.events, value: n(s.events)),
                AppRow(title: l10n.notesTitle, value: n(s.notes)),
                AppRow(title: l10n.categories, value: n(s.categories)),
                AppRow(
                  title: l10n.backupCustomHolidays,
                  value: n(s.customHolidays),
                ),
                AppRow(title: l10n.meritDiaryTitle, value: n(s.merit)),
                AppRow(title: l10n.peopleTitle, value: n(s.people)),
              ],
            ),
            const SizedBox(height: 18),
            AppGroup(
              children: [
                AppRow(
                  key: const ValueKey('backup-merge'),
                  title: l10n.backupMerge,
                  subtitle: l10n.backupMergeSubtitle,
                  tone: AppRowTone.accent,
                  onTap: () => Navigator.of(sheetContext).pop(false),
                ),
                AppRow(
                  key: const ValueKey('backup-replace'),
                  title: l10n.backupReplace,
                  subtitle: l10n.backupReplaceSubtitle,
                  tone: AppRowTone.destructive,
                  onTap: () => Navigator.of(sheetContext).pop(true),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AppPage(
      title: l10n.backupTitle,
      previousTitle: l10n.privacyAndData,
      largeTitle: false,
      children: [
        AppGroup(
          footer: l10n.backupFooter,
          children: [
            AppRow(
              key: const ValueKey('backup-now'),
              icon: AppIcons.cloudUpload,
              iconColor: const Color(0xFF2F9E5B),
              title: l10n.backupNow,
              onTap: _busy ? null : _backUp,
            ),
            AppRow(
              key: const ValueKey('backup-restore'),
              icon: AppIcons.backup,
              iconColor: const Color(0xFF4C5BD4),
              title: l10n.backupRestore,
              onTap: _busy ? null : _restore,
            ),
          ],
        ),
        _automatic(context, l10n),
        AppGroup(
          footer: l10n.backupIcsFooter,
          children: [
            AppRow(
              key: const ValueKey('backup-ics'),
              icon: AppIcons.eventDone,
              iconColor: const Color(0xFFF08A1C),
              title: l10n.backupIcs,
              onTap: _busy ? null : _exportIcs,
            ),
            AppRow(
              key: const ValueKey('backup-ics-import'),
              icon: AppIcons.eventNote,
              iconColor: const Color(0xFF8E6CEF),
              title: l10n.icsImport,
              onTap: _busy ? null : _importIcs,
            ),
          ],
        ),
        if (_busy) const Center(child: CircularProgressIndicator()),
      ],
    );
  }

  /// Back up automatically: on, the folder, how often, the last backup
  /// and restoring one. On the web, a note to download instead.
  Widget _automatic(BuildContext context, AppLocalizations l10n) {
    final auto = _auto;
    if (auto == null) {
      return Padding(
        key: const ValueKey('auto-backup-web'),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Text(
          l10n.autoBackupWeb,
          style: TextStyle(fontSize: 13, color: context.tokens.secondaryLabel),
        ),
      );
    }
    return ListenableBuilder(
      listenable: auto,
      builder: (context, _) {
        final on = auto.enabled && auto.folderId != null;
        final last = auto.last;
        final format = context.calendarFormat;
        Future<void> choose() => _run(() async {
          await auto.chooseFolder();
        });
        return AppGroup(
          label: l10n.autoBackupTitle,
          footer: l10n.autoBackupFooter(context.uiNumber(AutoBackup.keep)),
          children: [
            AppRow(
              icon: AppIcons.refresh,
              iconColor: const Color(0xFF2F9E5B),
              title: l10n.autoBackupTitle,
              trailing: AppSwitch(
                key: const ValueKey('auto-backup-switch'),
                value: on,
                onChanged: _busy
                    ? null
                    : (value) => value
                          ? (auto.folderId == null
                                ? choose()
                                : _run(() => auto.setEnabled(true)))
                          : _run(() => auto.setEnabled(false)),
              ),
            ),
            if (on) ...[
              AppRow(
                key: const ValueKey('auto-backup-folder'),
                title: l10n.autoBackupFolder,
                value: auto.folderName ?? l10n.autoBackupChooseFolder,
                subtitle: auto.failed ? l10n.autoBackupFailed : null,
                chevron: true,
                onTap: _busy ? null : choose,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 8, 14, 8),
                child: AppSegmented<AutoBackupFrequency>(
                  key: const ValueKey('auto-backup-frequency'),
                  segments: {
                    AutoBackupFrequency.weekly: l10n.autoBackupWeekly,
                    AutoBackupFrequency.monthly: l10n.autoBackupMonthly,
                  },
                  value: auto.frequency,
                  onChanged: (value) => auto.setFrequency(value),
                ),
              ),
              AppRow(
                key: const ValueKey('auto-backup-last'),
                title: l10n.autoBackupLast,
                value: last == null
                    ? l10n.autoBackupNever
                    : _when(format, last),
              ),
              AppRow(
                key: const ValueKey('auto-backup-restore'),
                title: l10n.autoBackupRestore,
                tone: AppRowTone.accent,
                chevron: true,
                onTap: _busy ? null : () => _restoreAutomatic(auto),
              ),
            ],
          ],
        );
      },
    );
  }
}
