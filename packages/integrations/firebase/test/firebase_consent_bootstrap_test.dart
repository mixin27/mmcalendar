import 'dart:async';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integrations_database/integrations_database.dart';
import 'package:integrations_firebase/integrations_firebase.dart';

void main() {
  group('with a database', () {
    late AppDatabase database;

    setUp(() => database = AppDatabase(NativeDatabase.memory()));
    tearDown(() => database.close());

    test(
      'analytics and crash reports stay off until the user agrees',
      () async {
        final consent = await const FirebaseConsentBootstrap().loadConsent(
          database: database,
        );
        expect(consent.enableAnalytics, isFalse);
        expect(consent.enableCrashlytics, isFalse);
      },
    );

    test('a saved choice is kept', () async {
      await database.settingsDao.setSetting('enable_analytics', 'true');
      await database.settingsDao.setSetting('enable_crashlytics', 'false');
      final consent = await const FirebaseConsentBootstrap().loadConsent(
        database: database,
      );
      expect(consent.enableAnalytics, isTrue);
      expect(consent.enableCrashlytics, isFalse);
    });
  });

  test('a database that never answers starts with both off', () async {
    // On web the database can fail to open without an error; startup
    // used to wait for it forever (a blank page).
    final stuck = AppDatabase(_NeverOpens());
    addTearDown(() => stuck.close());
    final watch = Stopwatch()..start();
    final consent = await const FirebaseConsentBootstrap()
        .loadConsent(database: stuck)
        .timeout(
          FirebaseConsentBootstrap.consentReadTimeout +
              const Duration(seconds: 2),
        );
    expect(consent.enableAnalytics, isFalse);
    expect(consent.enableCrashlytics, isFalse);
    // It waited for the database, then gave up: no shortcut.
    expect(
      watch.elapsed,
      greaterThanOrEqualTo(FirebaseConsentBootstrap.consentReadTimeout),
    );
  });
}

/// A connection whose open never completes.
class _NeverOpens extends QueryExecutor {
  @override
  SqlDialect get dialect => SqlDialect.sqlite;

  @override
  Future<bool> ensureOpen(QueryExecutorUser user) => Completer<bool>().future;

  @override
  Future<void> close() async {}

  @override
  Never noSuchMethod(Invocation invocation) =>
      throw UnimplementedError(invocation.memberName.toString());
}
