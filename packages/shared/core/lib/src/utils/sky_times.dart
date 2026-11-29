import 'dart:math' as math;

import 'sky_city.dart';

/// Dawn, sunrise, sunset, moonrise and moonset on one day in one city,
/// worked out on the device. Times are the city's wall-clock time (its
/// [SkyCity.utcOffsetMinutes]), as plain local [DateTime]s, rounded to the
/// minute. A time is null when it doesn't happen that day: the moon skips
/// one rise and one set each month.
///
/// The sun follows NOAA's solar equations (within a minute); the moon uses
/// the Astronomical Almanac's low-precision series and a search for the
/// moment it crosses the horizon (within a few minutes).
class SkyTimes {
  const SkyTimes({
    this.dawn,
    this.sunrise,
    this.sunset,
    this.moonrise,
    this.moonset,
  });

  /// The times on [day] (its date only) in [city]. Memoized.
  factory SkyTimes.on(DateTime day, SkyCity city) => _cache.putIfAbsent(
    '${city.id}|${day.year}-${day.month}-${day.day}',
    () => _compute(DateTime.utc(day.year, day.month, day.day), city),
  );

  /// Civil dawn: the sun 6° below the horizon, when the sky first lightens.
  final DateTime? dawn;
  final DateTime? sunrise;
  final DateTime? sunset;
  final DateTime? moonrise;
  final DateTime? moonset;

  static final _cache = <String, SkyTimes>{};

  static SkyTimes _compute(DateTime date, SkyCity city) {
    // Midnight that starts the city's day, in UTC.
    final start = date.subtract(Duration(minutes: city.utcOffsetMinutes));
    DateTime? local(DateTime? utc) {
      if (utc == null) return null;
      final t = utc.add(Duration(minutes: city.utcOffsetMinutes));
      final rounded = DateTime(t.year, t.month, t.day, t.hour, t.minute);
      return t.second >= 30 ? rounded.add(const Duration(minutes: 1)) : rounded;
    }

    final (moonrise, moonset) = _moonEvents(start, city);
    return SkyTimes(
      dawn: local(_sunEvent(date, city, -6, rising: true)),
      sunrise: local(_sunEvent(date, city, -0.833, rising: true)),
      sunset: local(_sunEvent(date, city, -0.833, rising: false)),
      moonrise: local(moonrise),
      moonset: local(moonset),
    );
  }

  // ---- The sun (NOAA) -----------------------------------------------------

  /// When the sun's centre is at [altitude] degrees on [date] (UTC date),
  /// rising or setting; null when it never gets there.
  static DateTime? _sunEvent(
    DateTime date,
    SkyCity city,
    double altitude, {
    required bool rising,
  }) {
    // Start at local solar noon, then refine twice at the event's time.
    var minutes = 720 - 4 * city.longitude;
    for (var i = 0; i < 3; i++) {
      final jd = _julianDay(
        date.add(Duration(seconds: (minutes * 60).round())),
      );
      final (declination, equationOfTime) = _sunPosition(jd);
      final lat = _rad(city.latitude);
      final cosH =
          (math.sin(_rad(altitude)) - math.sin(lat) * math.sin(declination)) /
          (math.cos(lat) * math.cos(declination));
      if (cosH.abs() > 1) return null;
      final hourAngle = _deg(math.acos(cosH));
      minutes =
          720 -
          4 * (city.longitude + (rising ? hourAngle : -hourAngle)) -
          equationOfTime;
    }
    return date.add(Duration(seconds: (minutes * 60).round()));
  }

  /// The sun's declination (radians) and the equation of time (minutes).
  static (double, double) _sunPosition(double jd) {
    final t = (jd - 2451545) / 36525;
    final l0 = (280.46646 + t * (36000.76983 + t * 0.0003032)) % 360;
    final m = 357.52911 + t * (35999.05029 - 0.0001537 * t);
    final e = 0.016708634 - t * (0.000042037 + 0.0000001267 * t);
    final c =
        math.sin(_rad(m)) * (1.914602 - t * (0.004817 + 0.000014 * t)) +
        math.sin(_rad(2 * m)) * (0.019993 - 0.000101 * t) +
        math.sin(_rad(3 * m)) * 0.000289;
    final omega = 125.04 - 1934.136 * t;
    final lambda = l0 + c - 0.00569 - 0.00478 * math.sin(_rad(omega));
    final epsilon =
        23 +
        (26 + (21.448 - t * (46.815 + t * (0.00059 - t * 0.001813))) / 60) /
            60 +
        0.00256 * math.cos(_rad(omega));
    final declination = math.asin(
      math.sin(_rad(epsilon)) * math.sin(_rad(lambda)),
    );
    final y = math.pow(math.tan(_rad(epsilon) / 2), 2).toDouble();
    final l = _rad(l0), mr = _rad(m);
    final equationOfTime =
        4 *
        _deg(
          y * math.sin(2 * l) -
              2 * e * math.sin(mr) +
              4 * e * y * math.sin(mr) * math.cos(2 * l) -
              0.5 * y * y * math.sin(4 * l) -
              1.25 * e * e * math.sin(2 * mr),
        );
    return (declination, equationOfTime);
  }

  // ---- The moon -----------------------------------------------------------

  /// The first moonrise and moonset in the 24 hours from [start] (UTC).
  static (DateTime?, DateTime?) _moonEvents(DateTime start, SkyCity city) {
    // Above the horizon by this much (degrees): parallax, refraction and
    // the moon's radius, per the Almanac.
    double above(DateTime t) {
      final (altitude, parallax) = _moonAltitude(t, city);
      return altitude - (0.7275 * parallax - 0.5667);
    }

    DateTime? rise, set;
    const step = Duration(minutes: 30);
    var t0 = start;
    var a0 = above(t0);
    for (var i = 0; i < 48 && (rise == null || set == null); i++) {
      final t1 = t0.add(step);
      final a1 = above(t1);
      if (a0 < 0 && a1 >= 0 && rise == null) {
        rise = _crossing(t0, t1, above);
      } else if (a0 >= 0 && a1 < 0 && set == null) {
        set = _crossing(t0, t1, above);
      }
      t0 = t1;
      a0 = a1;
    }
    return (rise, set);
  }

  /// Where [f] changes sign between [a] and [b], to the second.
  static DateTime _crossing(
    DateTime a,
    DateTime b,
    double Function(DateTime) f,
  ) {
    var lo = a, hi = b;
    final rising = f(a) < 0;
    while (hi.difference(lo).inSeconds > 5) {
      final mid = lo.add(Duration(seconds: hi.difference(lo).inSeconds ~/ 2));
      if ((f(mid) < 0) == rising) {
        lo = mid;
      } else {
        hi = mid;
      }
    }
    return lo.add(Duration(seconds: hi.difference(lo).inSeconds ~/ 2));
  }

  /// The moon's geocentric altitude and horizontal parallax (degrees).
  static (double, double) _moonAltitude(DateTime utc, SkyCity city) {
    final jd = _julianDay(utc);
    final t = (jd - 2451545) / 36525;
    double s(double a, double b) => math.sin(_rad(a + b * t));
    double c(double a, double b) => math.cos(_rad(a + b * t));
    final lambda =
        218.32 +
        481267.881 * t +
        6.29 * s(135.0, 477198.87) -
        1.27 * s(259.3, -413335.36) +
        0.66 * s(235.7, 890534.22) +
        0.21 * s(269.9, 954397.74) -
        0.19 * s(357.5, 35999.05) -
        0.11 * s(186.5, 966404.03);
    final beta =
        5.13 * s(93.3, 483202.02) +
        0.28 * s(228.2, 960400.89) -
        0.28 * s(318.3, 6003.15) -
        0.17 * s(217.6, -407332.21);
    final parallax =
        0.9508 +
        0.0518 * c(135.0, 477198.87) +
        0.0095 * c(259.3, -413335.36) +
        0.0078 * c(235.7, 890534.22) +
        0.0028 * c(269.9, 954397.74);

    // Ecliptic to equatorial.
    final eps = _rad(23.439 - 0.013 * t);
    final l = _rad(lambda), b = _rad(beta);
    final ra = math.atan2(
      math.sin(l) * math.cos(eps) - math.tan(b) * math.sin(eps),
      math.cos(l),
    );
    final dec = math.asin(
      math.sin(b) * math.cos(eps) + math.cos(b) * math.sin(eps) * math.sin(l),
    );

    // Hour angle from sidereal time.
    final gmst =
        280.46061837 + 360.98564736629 * (jd - 2451545) + 0.000387933 * t * t;
    final hourAngle = _rad(gmst + city.longitude) - ra;
    final lat = _rad(city.latitude);
    final altitude = math.asin(
      math.sin(lat) * math.sin(dec) +
          math.cos(lat) * math.cos(dec) * math.cos(hourAngle),
    );
    return (_deg(altitude), parallax);
  }

  static double _julianDay(DateTime utc) =>
      utc.millisecondsSinceEpoch / 86400000.0 + 2440587.5;
  static double _rad(double d) => d * math.pi / 180;
  static double _deg(double r) => r * 180 / math.pi;
}
