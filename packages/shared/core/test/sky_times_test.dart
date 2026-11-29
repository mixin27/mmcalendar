import 'package:flutter_test/flutter_test.dart';
import 'package:shared_core/shared_core.dart';

/// Checked against timeanddate.com's tables (local time).
void main() {
  void near(DateTime? actual, String expected, {int minutes = 2}) {
    expect(actual, isNotNull, reason: 'expected $expected');
    final [h, m] = expected.split(':').map(int.parse).toList();
    final diff = (actual!.hour * 60 + actual.minute) - (h * 60 + m);
    expect(
      diff.abs(),
      lessThanOrEqualTo(minutes),
      reason: 'got ${actual.hour}:${actual.minute}, expected $expected',
    );
  }

  final yangon = SkyCities.yangon;
  final mandalay = SkyCities.byId('mandalay');
  final tokyo = SkyCities.byId('tokyo');

  test('sun in Yangon and Mandalay', () {
    final jan = SkyTimes.on(DateTime(2026, 1, 15), yangon);
    near(jan.dawn, '06:14');
    near(jan.sunrise, '06:37');
    near(jan.sunset, '17:51');
    final jun = SkyTimes.on(DateTime(2026, 6, 21), yangon);
    near(jun.dawn, '05:09');
    near(jun.sunrise, '05:33');
    near(jun.sunset, '18:41');
    final dec = SkyTimes.on(DateTime(2026, 12, 1), mandalay);
    near(dec.dawn, '06:03');
    near(dec.sunrise, '06:27');
    near(dec.sunset, '17:21');
  });

  test('moon in Yangon and Tokyo', () {
    final jan = SkyTimes.on(DateTime(2026, 1, 15), yangon);
    near(jan.moonrise, '03:37', minutes: 3);
    near(jan.moonset, '14:46', minutes: 3);
    final jun = SkyTimes.on(DateTime(2026, 6, 21), yangon);
    near(jun.moonrise, '11:31', minutes: 3);
    near(jun.moonset, '23:53', minutes: 3);
    final tokyoDec = SkyTimes.on(DateTime(2026, 12, 1), tokyo);
    near(tokyoDec.moonrise, '23:44', minutes: 3);
    near(tokyoDec.moonset, '11:57', minutes: 3);
  });

  test('a day without a moonrise', () {
    final dec = SkyTimes.on(DateTime(2026, 12, 1), yangon);
    expect(dec.moonrise, isNull);
    near(dec.moonset, '12:12', minutes: 3);
  });

  test('cities', () {
    expect(SkyCities.byId(null), yangon);
    expect(SkyCities.byId('nowhere'), yangon);
    expect(SkyCities.all.map((c) => c.id).toSet().length, SkyCities.all.length);
    expect(tokyo.name('my'), 'တိုကျို');
    expect(SkyLocation.chosen.value, isNull);
    expect(SkyLocation.city, yangon);
  });
}
