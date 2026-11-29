import 'package:flutter/foundation.dart';

/// A city for sunrise, sunset and moon times (Settings › Location): a name
/// in English and Myanmar, where it is, and its fixed UTC offset. None of
/// the bundled cities uses daylight saving.
@immutable
class SkyCity {
  const SkyCity(
    this.id,
    this.nameEn,
    this.nameMy,
    this.latitude,
    this.longitude, {
    this.utcOffsetMinutes = 390,
    this.abroad = false,
  });

  /// Saved in settings; never changes.
  final String id;
  final String nameEn;
  final String nameMy;

  /// Degrees, north positive.
  final double latitude;

  /// Degrees, east positive.
  final double longitude;

  /// Myanmar Time (UTC+6:30) unless [abroad].
  final int utcOffsetMinutes;

  /// Outside Myanmar.
  final bool abroad;

  /// The name for the interface language code ("my" or "en").
  String name(String languageCode) => languageCode == 'my' ? nameMy : nameEn;

  @override
  bool operator ==(Object other) => other is SkyCity && other.id == id;

  @override
  int get hashCode => id.hashCode;
}

/// The bundled cities: Myanmar's region and state capitals and larger
/// towns, then a few abroad where many people from Myanmar live.
abstract final class SkyCities {
  static const yangon = SkyCity('yangon', 'Yangon', 'ရန်ကုန်', 16.80, 96.16);

  static const all = <SkyCity>[
    yangon,
    SkyCity('mandalay', 'Mandalay', 'မန္တလေး', 21.97, 96.08),
    SkyCity('naypyitaw', 'Nay Pyi Taw', 'နေပြည်တော်', 19.75, 96.13),
    SkyCity('bago', 'Bago', 'ပဲခူး', 17.34, 96.48),
    SkyCity('dawei', 'Dawei', 'ထားဝယ်', 14.08, 98.19),
    SkyCity('hakha', 'Hakha', 'ဟားခါး', 22.65, 93.61),
    SkyCity('hinthada', 'Hinthada', 'ဟင်္သာတ', 17.65, 95.46),
    SkyCity('hpa-an', 'Hpa-An', 'ဘားအံ', 16.89, 97.63),
    SkyCity('kalay', 'Kalay', 'ကလေး', 23.19, 94.06),
    SkyCity('kawthaung', 'Kawthaung', 'ကော့သောင်း', 9.98, 98.55),
    SkyCity('kengtung', 'Kengtung', 'ကျိုင်းတုံ', 21.29, 99.61),
    SkyCity('kyaukphyu', 'Kyaukphyu', 'ကျောက်ဖြူ', 19.43, 93.55),
    SkyCity('lashio', 'Lashio', 'လားရှိုး', 22.93, 97.75),
    SkyCity('loikaw', 'Loikaw', 'လွိုင်ကော်', 19.67, 97.21),
    SkyCity('magway', 'Magway', 'မကွေး', 20.15, 94.92),
    SkyCity('mawlamyine', 'Mawlamyine', 'မော်လမြိုင်', 16.49, 97.63),
    SkyCity('meiktila', 'Meiktila', 'မိတ္ထီလာ', 20.88, 95.86),
    SkyCity('monywa', 'Monywa', 'မုံရွာ', 22.11, 95.14),
    SkyCity('muse', 'Muse', 'မူဆယ်', 23.99, 97.90),
    SkyCity('myawaddy', 'Myawaddy', 'မြဝတီ', 16.69, 98.51),
    SkyCity('myeik', 'Myeik', 'မြိတ်', 12.44, 98.60),
    SkyCity('myingyan', 'Myingyan', 'မြင်းခြံ', 21.46, 95.39),
    SkyCity('myitkyina', 'Myitkyina', 'မြစ်ကြီးနား', 25.38, 97.40),
    SkyCity('nyaung-u', 'Nyaung-U (Bagan)', 'ညောင်ဦး (ပုဂံ)', 21.19, 94.92),
    SkyCity('pakokku', 'Pakokku', 'ပခုက္ကူ', 21.33, 95.08),
    SkyCity('pathein', 'Pathein', 'ပုသိမ်', 16.78, 94.73),
    SkyCity('pyay', 'Pyay', 'ပြည်', 18.82, 95.22),
    SkyCity('pyin-oo-lwin', 'Pyin Oo Lwin', 'ပြင်ဦးလွင်', 22.03, 96.46),
    SkyCity('shwebo', 'Shwebo', 'ရွှေဘို', 22.57, 95.70),
    SkyCity('sittwe', 'Sittwe', 'စစ်တွေ', 20.15, 92.90),
    SkyCity('tachileik', 'Tachileik', 'တာချီလိတ်', 20.45, 99.88),
    SkyCity('taunggyi', 'Taunggyi', 'တောင်ကြီး', 20.79, 97.04),
    SkyCity('taungoo', 'Taungoo', 'တောင်ငူ', 18.94, 96.43),
    SkyCity('thandwe', 'Thandwe', 'သံတွဲ', 18.46, 94.37),
    // Abroad.
    SkyCity(
      'bangkok',
      'Bangkok',
      'ဘန်ကောက်',
      13.75,
      100.50,
      utcOffsetMinutes: 420,
      abroad: true,
    ),
    SkyCity(
      'kuala-lumpur',
      'Kuala Lumpur',
      'ကွာလာလမ်ပူ',
      3.14,
      101.69,
      utcOffsetMinutes: 480,
      abroad: true,
    ),
    SkyCity(
      'singapore',
      'Singapore',
      'စင်ကာပူ',
      1.29,
      103.85,
      utcOffsetMinutes: 480,
      abroad: true,
    ),
    SkyCity(
      'seoul',
      'Seoul',
      'ဆိုးလ်',
      37.57,
      126.98,
      utcOffsetMinutes: 540,
      abroad: true,
    ),
    SkyCity(
      'tokyo',
      'Tokyo',
      'တိုကျို',
      35.68,
      139.69,
      utcOffsetMinutes: 540,
      abroad: true,
    ),
  ];

  /// The city saved as [id], or Yangon.
  static SkyCity byId(String? id) =>
      all.firstWhere((c) => c.id == id, orElse: () => yangon);
}

/// The city picked in Settings › Location; null until the person picks
/// one. The app loads it at start. Day details show [city] (Yangon until
/// then) with its name; the daily summary and widgets add times only once
/// one is picked.
abstract final class SkyLocation {
  static final chosen = ValueNotifier<SkyCity?>(null);

  /// [chosen], or Yangon.
  static SkyCity get city => chosen.value ?? SkyCities.yangon;
}
