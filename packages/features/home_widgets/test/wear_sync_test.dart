import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:home_widgets/src/data/datasources/widget_local_datasource.dart';
import 'package:shared_core/shared_core.dart';
import 'package:shared_widget_payload/shared_widget_payload.dart';

void main() {
  final today = DateTime(2026, 12, 7);

  test('the watch gets the next 90 days of birthdays and the city', () {
    final sync = WidgetLocalDataSource.wearSync(today, [
      WidgetBirthday(date: today, name: 'Today', turns: 30),
      WidgetBirthday(date: DateTime(2027, 3, 6), name: 'Day 89', turns: 4),
      // Day 90 is past what the watch shows.
      WidgetBirthday(date: DateTime(2027, 3, 7), name: 'Day 90', turns: 5),
      WidgetBirthday(date: DateTime(2026, 12, 6), name: 'Yesterday', turns: 1),
    ], SkyCities.yangon);
    expect(sync['v'], 1);
    expect(sync['city'], 'yangon');
    expect([for (final b in sync['bd']! as List) (b as Map)['n']], [
      'Today',
      'Day 89',
    ]);
    // What WearSync.kt and PhoneSync.kt check for.
    final json = jsonDecode(jsonEncode(sync)) as Map;
    expect(json.containsKey('v') && json['bd'] is List, isTrue);
  });

  test('no city and no birthdays still sends an empty list', () {
    expect(WidgetLocalDataSource.wearSync(today, const [], null), {
      'v': 1,
      'city': null,
      'bd': <Object?>[],
    });
  });
}
