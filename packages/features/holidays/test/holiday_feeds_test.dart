import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:holidays/holidays.dart';
import 'package:myanmar_calendar_dart/myanmar_calendar_dart.dart';

/// The committed feeds the website publishes (docs/holiday-feeds).
final _dir = Directory('../../../docs/holiday-feeds');

/// Rewrites the committed feeds for this year and the next three:
/// `UPDATE_HOLIDAY_FEEDS=1 flutter test test/holiday_feeds_test.dart`.
final _update = Platform.environment['UPDATE_HOLIDAY_FEEDS'] == '1';

List<Map<String, String>> _events(String ics) {
  final unfolded = ics.replaceAll('\r\n ', '');
  final out = <Map<String, String>>[];
  Map<String, String>? current;
  for (final line in unfolded.split('\r\n')) {
    if (line == 'BEGIN:VEVENT') {
      current = {};
    } else if (line == 'END:VEVENT') {
      out.add(current!);
      current = null;
    } else if (current != null) {
      final i = line.indexOf(':');
      current[line.substring(0, i)] = line.substring(i + 1);
    }
  }
  return out;
}

void main() {
  const year = 2026;
  final publicEn = const HolidayFeed(
    HolidayFeedKind.publicHolidays,
    Language.english,
  ).build(year);
  final allMy = const HolidayFeed(
    HolidayFeedKind.all,
    Language.myanmar,
  ).build(year);

  test('a valid calendar: CRLF lines of at most 75 bytes', () {
    for (final ics in [publicEn, allMy]) {
      expect(ics, startsWith('BEGIN:VCALENDAR\r\nVERSION:2.0\r\n'));
      expect(ics, endsWith('END:VCALENDAR\r\n'));
      for (final line in ics.split('\r\n')) {
        expect(utf8.encode(line).length, lessThanOrEqualTo(75), reason: line);
      }
    }
    expect(publicEn, contains('X-WR-CALNAME:Myanmar public holidays'));
    expect(publicEn, contains('X-MMCALENDAR-YEARS:2026-2029'));
  });

  test('public holidays only, four years, each with its own id', () {
    final events = _events(publicEn);
    final uids = events.map((e) => e['UID']).toSet();
    expect(uids, hasLength(events.length));
    expect(events.any((e) => e['UID']!.startsWith('sabbath-')), isFalse);
    final years = events.map((e) => e['DTSTART;VALUE=DATE']!.substring(0, 4));
    expect(years.toSet(), {'2026', '2027', '2028', '2029'});
    final newYear = events.firstWhere(
      (e) => e['UID'] == 'holiday-newYear-20270101@mmcalendar.kyawzayartun.com',
    );
    expect(newYear['DTEND;VALUE=DATE'], '20270102');
    expect(newYear['SUMMARY'], isNotEmpty);
  });

  test('Thingyan spans its days; the full feed adds Sabbaths', () {
    final thingyan = _events(publicEn).firstWhere(
      (e) => e['UID']!.contains('-2026') && e['UID']!.contains('thingyan'),
    );
    final start = DateTime.parse(thingyan['DTSTART;VALUE=DATE']!);
    final end = DateTime.parse(thingyan['DTEND;VALUE=DATE']!);
    expect(end.difference(start).inDays, greaterThan(1));

    final sabbaths = _events(
      allMy,
    ).where((e) => e['UID']!.startsWith('sabbath-2026')).toList();
    expect(sabbaths.length, inInclusiveRange(48, 52));
    expect(sabbaths.first['SUMMARY'], 'ဥပုသ်နေ့');
    expect(_events(allMy).length, greaterThan(_events(publicEn).length));
  });

  test('the same years give the same file', () {
    expect(
      const HolidayFeed(
        HolidayFeedKind.publicHolidays,
        Language.english,
      ).build(year),
      publicEn,
    );
  });

  // The website publishes docs/holiday-feeds. CI fails here when a
  // holiday change isn't in them, or they run out of years.
  test('the committed feeds are up to date', () {
    final now = DateTime.now().year;
    for (final feed in HolidayFeed.all) {
      final file = File('${_dir.path}/${feed.fileName}');
      if (_update) {
        _dir.createSync(recursive: true);
        file.writeAsStringSync(feed.build(now));
        continue;
      }
      expect(
        file.existsSync(),
        isTrue,
        reason: 'Missing ${file.path}. Run with UPDATE_HOLIDAY_FEEDS=1.',
      );
      final committed = file.readAsStringSync();
      final years = RegExp(
        r'X-MMCALENDAR-YEARS:(\d{4})-(\d{4})',
      ).firstMatch(committed)!;
      final first = int.parse(years.group(1)!);
      final last = int.parse(years.group(2)!);
      expect(
        committed,
        feed.build(first),
        reason:
            '${feed.fileName} is out of date. Run '
            'UPDATE_HOLIDAY_FEEDS=1 flutter test test/holiday_feeds_test.dart',
      );
      expect(
        last,
        greaterThanOrEqualTo(now + 1),
        reason:
            '${feed.fileName} ends in $last. Regenerate it for this year '
            'with UPDATE_HOLIDAY_FEEDS=1.',
      );
    }
  });
}
