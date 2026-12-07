// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Burmese (`my`).
class AppLocalizationsMy extends AppLocalizations {
  AppLocalizationsMy([String locale = 'my']) : super(locale);

  @override
  String get about => 'ဤအက်ပ်အကြောင်း';

  @override
  String get add => 'ထည့်မည်';

  @override
  String get addEvent => 'Event ထည့်မည်';

  @override
  String get allDay => 'တစ်နေ့လုံး';

  @override
  String get alternativeCalculationMethod => 'အခြားတွက်ချက်နည်း';

  @override
  String get alwaysUseDarkTheme => 'အမှောင် Theme ကို အမြဲသုံးမည်';

  @override
  String get alwaysUseLightTheme => 'အလင်း Theme ကို အမြဲသုံးမည်';

  @override
  String get analytics => 'အသုံးပြုမှု စာရင်းအင်း';

  @override
  String get analyticsDisabledChangeInSettings => 'Analytics ပိတ်ထားပြီးပါပြီ။ Settings တွင် ပြောင်းနိုင်သည်။';

  @override
  String get analyticsDisabledInSettings => 'Analytics ပိတ်ထားပြီးပါပြီ။ Settings တွင် ပြန်ဖွင့်နိုင်သည်။';

  @override
  String get analyticsEnabledChangeInSettings => 'ကျေးဇူးတင်ပါတယ်! Analytics ဖွင့်ထားပြီးပါပြီ။ Settings တွင် ပြောင်းနိုင်သည်။';

  @override
  String get anniversary_days => 'နှစ်ပတ်လည်နေ့များ';

  @override
  String get appLanguage => 'အက်ပ် ဘာသာစကား';

  @override
  String get apply => 'အသုံးပြုမည်';

  @override
  String get appUpdates => 'အက်ပ် အပ်ဒိတ်များ';

  @override
  String get appVersion => 'အက်ပ် ဗားရှင်း';

  @override
  String get appearance => 'အသွင်အပြင်';

  @override
  String get arithmetic => 'ဂဏန်းသင်္ချာ';

  @override
  String get astrological_information => 'နက္ခတ်ဗေဒဆိုင်ရာအချက်အလက်များ';

  @override
  String get astrology => 'နက္ခတ်ဗေဒင်';

  @override
  String get britishCalendarSystem => 'ဗြိတိသျှ ပြက္ခဒိန်စနစ်';

  @override
  String get buddhist_era => 'ဗုဒ္ဓခေတ် (BE)';

  @override
  String get calculate => 'တွက်ချက်မှု';

  @override
  String get calendar => 'ပြက္ခဒိန်';

  @override
  String get calendarChooseMonth => 'လ ရွေးမည်';

  @override
  String calendarDaysAgo(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String daysString = daysNumberFormat.format(days);

    return '$daysString ရက်က';
  }

  @override
  String calendarDaysFromToday(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String daysString = daysNumberFormat.format(days);

    return 'ယနေ့မှ $daysString ရက်အကြာ';
  }

  @override
  String calendarDaysShort(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String daysString = daysNumberFormat.format(days);

    return '$daysString ရက်';
  }

  @override
  String calendarEventCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Event $countString ခု',
    );
    return '$_temp0';
  }

  @override
  String get calendarFullDayDetails => 'နေ့အသေးစိတ် အပြည့်အစုံ';

  @override
  String get calendarFullDayDetailsSubtitle => 'ဗေဒင်၊ ဗုဒ္ဓပြက္ခဒိန်၊ AI prompt';

  @override
  String calendarInDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String daysString = daysNumberFormat.format(days);

    return '$daysString ရက်အကြာ';
  }

  @override
  String get calendarJumpToMonth => 'လသို့ သွားမည်';

  @override
  String calendarLabelCopied(String label) {
    return '$label ကူးယူပြီးပါပြီ!';
  }

  @override
  String get calendarLanguage => 'ပြက္ခဒိန် ဘာသာစကား';

  @override
  String calendarMakeYourCalendar(String year) {
    return 'သင့် $year ပြက္ခဒိန်ကို ဖန်တီးမည်';
  }

  @override
  String get calendarNextYear => 'နောက်နှစ်';

  @override
  String get calendarPreviousYear => 'ယခင်နှစ်';

  @override
  String get calendarStudio => 'ပြက္ခဒိန် စတူဒီယို';

  @override
  String get calendarToggleDayDetails => 'နေ့အသေးစိတ် ပြမည် သို့မဟုတ် ဖျောက်မည်';

  @override
  String get calendarType => 'ပြက္ခဒိန် အမျိုးအစား';

  @override
  String get calendarTypeBritish => 'ဗြိတိသျှ';

  @override
  String get calendarTypeGregorian => 'ဂရီဂေါရီယန်';

  @override
  String get calendarTypeJulian => 'ဂျူလီယန်';

  @override
  String get calendar_configuration => 'ပြက္ခဒိန်ဖွဲ့စည်းမှု';

  @override
  String get calendarUpcoming => 'လာမည့်ရက်များ';

  @override
  String get cancel => 'ပယ်ဖျက်မည်';

  @override
  String get categories => 'အမျိုးအစားများ';

  @override
  String get category => 'အမျိုးအစား';

  @override
  String get checkAgain => 'ထပ်မံစစ်ဆေးမည်';

  @override
  String get checkFailed => 'စစ်ဆေးမှု မအောင်မြင်ပါ';

  @override
  String get checkForNewVersionsAndUpdateSettings => 'ဗားရှင်းအသစ်များ စစ်ဆေးပြီး အပ်ဒိတ် ဆက်တင်များကို ကြည့်ရှုပါ';

  @override
  String get checkForUpdates => 'အပ်ဒိတ် စစ်ဆေးမည်';

  @override
  String get choose_your_view => 'သင်၏အမြင်ကိုရွေးချယ်ပါ';

  @override
  String get clear => 'ရှင်းမည်';

  @override
  String get clearPromoDataDebug => 'Promo Data ဖျက်ရန် (Debug)';

  @override
  String get close => 'ပိတ်မည်';

  @override
  String get colour => 'အရောင်';

  @override
  String get comingSoon => 'မကြာမီ ရရှိမည်';

  @override
  String get consentDescription => 'Myanmar Calendar သည် သင့်အတွေ့အကြုံကို တိုးတက်ကောင်းမွန်စေရန် analytics နှင့် crash reports များကို စုဆောင်းလိုပါသည်။\n\nဤဒေတာကို တတိယပါတီများနှင့် မမျှဝေပါ။';

  @override
  String get consentDialogDescription => 'Myanmar Calendar သည် သင့်အတွေ့အကြုံကို တိုးတက်ကောင်းမွန်စေရန် analytics နှင့် crash reports များကို စုဆောင်းလိုပါသည်။ ဤဒေတာကို တတိယပါတီများနှင့် မမျှဝေပါ။\n\nဤဆက်တင်များကို Settings > Privacy & Data တွင် အချိန်မရွေး ပြောင်းနိုင်ပါသည်။';

  @override
  String get consentSettingsHint => 'ဤဆက်တင်များကို Settings > Privacy & Data တွင် အချိန်မရွေး ပြောင်းနိုင်ပါသည်';

  @override
  String get convert => 'ပြောင်းလဲခြင်း';

  @override
  String get converter => 'ပြောင်းလဲခြင်း';

  @override
  String get converterBirth => 'မွေးနေ့';

  @override
  String get converterConvertTab => 'ပြောင်း';

  @override
  String get birthDate => 'မွေးသက္ကရာဇ်';

  @override
  String get birthBeforeNoon => 'မွန်းမတည့်မီ';

  @override
  String get birthAfterNoon => 'မွန်းလွဲ';

  @override
  String birthBornOn(String weekday) {
    return '$weekday နေ့ မွေး';
  }

  @override
  String birthAnimal(String sign) {
    String _temp0 = intl.Intl.selectLogic(
      sign,
      {
        'sunday': 'ဂဠုန်',
        'monday': 'ကျား',
        'tuesday': 'ခြင်္သေ့',
        'wednesday': 'ဆင်',
        'rahu': 'ဟိုင်း',
        'thursday': 'ကြွက်',
        'friday': 'ပူး',
        'saturday': 'နဂါး',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String birthPlanet(String sign) {
    String _temp0 = intl.Intl.selectLogic(
      sign,
      {
        'sunday': 'တနင်္ဂနွေ',
        'monday': 'တနင်္လာ',
        'tuesday': 'အင်္ဂါ',
        'wednesday': 'ဗုဒ္ဓဟူး',
        'rahu': 'ရာဟု',
        'thursday': 'ကြာသပတေး',
        'friday': 'သောကြာ',
        'saturday': 'စနေ',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get birthAge => 'အသက်';

  @override
  String get birthNextBirthday => 'နောက် မွေးနေ့';

  @override
  String get birthMyanmarBirthday => 'မြန်မာ မွေးနေ့';

  @override
  String get birthMyanmarFooter => 'နှစ်စဉ် မြန်မာ လနှင့် ရက် တူသည့်နေ့ ဖြစ်သည်။ လကွယ်နေ့ မွေးလျှင် ထိုလ၏ လကွယ်နေ့၊ ပဝါဆိုလ မွေးလျှင် ဝါဆိုလ ဖြစ်သည်။';

  @override
  String get converterAddSub => 'ပေါင်း/နုတ်';

  @override
  String get converterConvertedDate => 'ပြောင်းလဲထားသော ရက်စွဲ';

  @override
  String get converterDateArithmetic => 'ရက်စွဲ တွက်ချက်ခြင်း';

  @override
  String get converterDateDifference => 'ရက်စွဲ ကွာခြားချက်';

  @override
  String converterDaysUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ရက်',
    );
    return '$_temp0';
  }

  @override
  String get converterDifference => 'ကွာခြား';

  @override
  String get converterEnd => 'ပြီးဆုံးရက်';

  @override
  String get converterEnterMyanmarDate => 'မြန်မာ နှစ်၊ လ နှင့် ရက် ထည့်ပါ။';

  @override
  String get converterEnterWholeNumber => '၀ ထက်ကြီးသော ကိန်းပြည့် ထည့်ပါ။';

  @override
  String get converterFrom => 'မှ';

  @override
  String converterInDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ရက်အကြာ',
    );
    return '$_temp0';
  }

  @override
  String get converterMonthDayRange => 'လသည် ၀–၁၄ ဖြစ်ပြီး ရက်သည် ၁–၃၀ ဖြစ်ရမည်။';

  @override
  String get converterMonthFooter => 'လ: ၀ = ပဌမဝါဆို၊ ၁–၁၂ = တန်ခူးမှ တပေါင်း၊ ၁၃ = နှောင်းတန်ခူး၊ ၁၄ = ဒုတိယဝါဆို။';

  @override
  String get converterMoonPhase => 'လအခြေအနေ';

  @override
  String get converterMyanmarDate => 'မြန်မာ ရက်စွဲ';

  @override
  String get converterMyanmarToWestern => 'မြန်မာ → အင်္ဂလိပ်';

  @override
  String converterNextPhase(String name) {
    return 'နောက်လာမည့် $name';
  }

  @override
  String get converterResult => 'ရလဒ်';

  @override
  String get converterStart => 'စတင်ရက်';

  @override
  String get converterStartFromToday => 'ယနေ့မှ စမည်';

  @override
  String get converterSubtract => 'နုတ်မည်';

  @override
  String get converterSwapDates => 'ရက်စွဲများ လဲမည်';

  @override
  String get converterTodayLower => 'ယနေ့';

  @override
  String converterUnit(String unit) {
    String _temp0 = intl.Intl.selectLogic(
      unit,
      {
        'days': 'ရက်',
        'weeks': 'ပတ်',
        'months': 'လ',
        'years': 'နှစ်',
        'other': '$unit',
      },
    );
    return '$_temp0';
  }

  @override
  String get converterValue => 'တန်ဖိုး';

  @override
  String get converterWesternToMyanmar => 'အင်္ဂလိပ် → မြန်မာ';

  @override
  String get copied => 'ကူးယူပြီးပါပြီ';

  @override
  String get copy => 'ကူးယူမည်';

  @override
  String get crashReports => 'ပျက်ကျမှု အစီရင်ခံစာများ';

  @override
  String get create => 'ဖန်တီးမည်';

  @override
  String get currentVersion => 'လက်ရှိ ဗားရှင်း';

  @override
  String currentVersionWithBuild(Object version, Object build) {
    return 'လက်ရှိ: $version ($build)';
  }

  @override
  String get custom => 'စိတ်ကြိုက်';

  @override
  String get dark => 'အမှောင်';

  @override
  String get date => 'ရက်စွဲ';

  @override
  String get day => 'နေ့';

  @override
  String get day_view => 'နေ့မြင်ကွင်း';

  @override
  String get dayDetailsAddEvent => 'Event ထည့်မည်';

  @override
  String get dayDetailsAiHoroscopePrompt => 'AI ဟောစာတမ်း Prompt';

  @override
  String get dayDetailsAiHoroscopePromptSubtitle => 'ဤနေ့အတွက် အသင့်ရေးထားသော prompt ကို ကူးယူပါ';

  @override
  String get dayDetailsAiPromptHint => 'ဤနေ့၏ ဟောစာတမ်းအတွက် AI assistant (ChatGPT, Gemini, …) တစ်ခုခုတွင် ကူးထည့်ပါ။ ဤအက်ပ်မှ မည်သည့်အချက်အလက်မှ မပို့ပါ။';

  @override
  String get dayDetailsBuddhistCalendar => 'ဗုဒ္ဓပြက္ခဒိန်';

  @override
  String get dayDetailsCopyPrompt => 'Prompt ကူးယူမည်';

  @override
  String get dayDetailsErrorLoadingEvents => 'Events များ ဖွင့်၍ မရပါ';

  @override
  String dayDetailsFailedToUpdateEvent(String error) {
    return 'Event ကို ပြင်ဆင်၍ မရပါ: $error';
  }

  @override
  String dayDetailsFortnightDayPercentLit(String day, String percent) {
    return '$day ရက် · $percent% လင်း';
  }

  @override
  String get dayDetailsJumpToDate => 'ရက်စွဲသို့ သွားမည်';

  @override
  String get dayDetailsLoadingEvents => 'Events များ ဖွင့်နေသည်…';

  @override
  String get dayDetailsMarkNotDone => 'မပြီးသေးကြောင်း မှတ်မည်';

  @override
  String get dayDetailsNextDay => 'နောက်နေ့';

  @override
  String get dayDetailsNoEventsAddEvent => 'Event မရှိပါ · Event ထည့်မည်';

  @override
  String dayDetailsPercentLit(String percent) {
    return '$percent% လင်း';
  }

  @override
  String get dayDetailsPreviousDay => 'ယခင်နေ့';

  @override
  String get dayDetailsPromptCopied => 'Prompt ကို ကူးယူပြီးပါပြီ';

  @override
  String get dayDetailsPyathada => 'ပြဿဒါး';

  @override
  String get dayDetailsShareDay => 'နေ့ကို မျှဝေမည်';

  @override
  String get dayDetailsShareFailed => 'မျှဝေ၍ မရပါ';

  @override
  String get dayDetailsShareSubject => 'မြန်မာပြက္ခဒိန်ကို ကြည့်ပေးပါ';

  @override
  String get dayDetailsSpecial => 'ထူးခြားရက်';

  @override
  String get dayDetailsYatyaza => 'ရက်ရာဇာ';

  @override
  String get dayDetailsYearType => 'နှစ်အမျိုးအစား';

  @override
  String get days => 'ရက်';

  @override
  String get defaultCalculationMethod => 'မူလတွက်ချက်နည်း';

  @override
  String get defaultLabel => 'မူလ';

  @override
  String get delete => 'ဖျက်မည်';

  @override
  String get deleteEvent => 'Event ဖျက်မည်';

  @override
  String get deleteEventQuestion => 'Event ကို ဖျက်မလား?';

  @override
  String get description => 'ဖော်ပြချက်';

  @override
  String get developer => 'Kyaw Zayar Tun';

  @override
  String get disableAll => 'အားလုံး ပိတ်မည်';

  @override
  String get displayAnniversaryDaysIndicators => 'နှစ်ပတ်လည်နေ့ အမှတ်အသားများ ပြသမည်';

  @override
  String get displayAppInEnglish => 'အက်ပ်ကို အင်္ဂလိပ်ဖြင့် ပြသမည်';

  @override
  String get displayAppInMyanmar => 'အက်ပ်ကို မြန်မာဖြင့် ပြသမည်';

  @override
  String get displayAstrologicalIndicators => 'နက္ခတ်ဗေဒ အမှတ်အသားများ ပြသမည်';

  @override
  String displayCalendarIn(Object language) {
    return 'ပြက္ခဒိန်ကို $language ဖြင့် ပြသမည်';
  }

  @override
  String get displayHolidayIndicators => 'ရုံးပိတ်ရက် အမှတ်အသားများ ပြသမည်';

  @override
  String get displayMyanmarCalendarDates => 'မြန်မာ ပြက္ခဒိန် ရက်စွဲများ ပြသမည်';

  @override
  String get displaySabbathIndicators => 'ဥပုသ် အမှတ်အသားများ ပြသမည်';

  @override
  String get displayWesternCalendarDates => 'အနောက်တိုင်း ပြက္ခဒိန် ရက်စွဲများ ပြသမည်';

  @override
  String get display_preferences => 'ပြသရန် ဆက်တင်များ';

  @override
  String get edit => 'ပြင်မည်';

  @override
  String get editEvent => 'Event ပြင်မည်';

  @override
  String get enableAll => 'အားလုံး ဖွင့်မည်';

  @override
  String get english => 'အင်္ဂလိပ်';

  @override
  String get errorLoadingSettings => 'ဆက်တင်များ ဖတ်ရာတွင် အမှားဖြစ်ပွား';

  @override
  String get errorTitle => 'အမှား';

  @override
  String errorWithMessage(Object error) {
    return 'အမှား: $error';
  }

  @override
  String get event => 'Event';

  @override
  String get events => 'ပွဲစဉ်များ';

  @override
  String get eventsAddReminder => 'သတိပေးချက် ထည့်မည်';

  @override
  String get eventsAddTagHint => 'တဂ်ရိုက်ထည့်ပြီး Return နှိပ်ပါ';

  @override
  String get eventsBuiltInCategoriesFooter => 'မူလပါရှိသော အမျိုးအစားများကို ပြောင်း၍မရပါ။';

  @override
  String get eventsCategoryColour => 'အမျိုးအစား အရောင်';

  @override
  String get eventsCompleted => 'ပြီးဆုံးပြီ';

  @override
  String get eventsCouldNotLoadEvent => 'ဤ Event ကို ဖွင့်၍မရပါ';

  @override
  String get eventsCreateEvent => 'Event ဖန်တီးမည်';

  @override
  String get eventsCustomCategoriesEmptyFooter => 'သင့် Event များအတွက် အမျိုးအစားများ ဖန်တီးပါ။';

  @override
  String get eventsCustomCategoriesFooter => 'အမည်ပြောင်းရန်၊ အရောင်ပြောင်းရန် သို့မဟုတ် ဖျက်ရန် အမျိုးအစားကို နှိပ်ပါ။';

  @override
  String eventsDayEventsSemantics(String date, int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$date၊ Event $countString ခု';
  }

  @override
  String get eventsDeleteCategory => 'အမျိုးအစား ဖျက်မည်';

  @override
  String get eventsDeleteCategoryMessage => '၎င်း၏ Event များ ကျန်ရှိနေမည်ဖြစ်ပြီး ဤအမျိုးအစားနှင့် ချိတ်ဆက်မှုသာ ပျက်သွားပါမည်။';

  @override
  String eventsDeleteCategoryQuestion(String name) {
    return '“$name” ကို ဖျက်မလား?';
  }

  @override
  String get eventsDeleteEventMessage => 'ဤ Event ကို ဖယ်ရှားပါမည်။ ပြန်ပြင်၍ မရပါ။';

  @override
  String get eventsDeleteThisOccurrence => 'ဤတစ်ကြိမ်ကို ဖျက်မည်';

  @override
  String get eventsDeleteThisOccurrenceQuestion => 'ဤတစ်ကြိမ်ကို ဖျက်မလား?';

  @override
  String get eventsEditCategory => 'အမျိုးအစား ပြင်ဆင်ရန်';

  @override
  String get eventsEditEventTitle => 'Event ပြင်ဆင်ရန်';

  @override
  String eventsEventCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Event $countString ခု';
  }

  @override
  String get eventsEventCreated => 'Event ဖန်တီးပြီးပါပြီ';

  @override
  String get eventsEventNotFound => 'Event ကို ရှာမတွေ့ပါ';

  @override
  String get eventsEventUpdated => 'Event ပြင်ဆင်ပြီးပါပြီ';

  @override
  String eventsEventWillBeRemoved(String title) {
    return '“$title” ကို ဖယ်ရှားပါမည်။ ပြန်ပြင်၍ မရပါ။';
  }

  @override
  String get eventsFillRequiredFields => 'လိုအပ်သော အကွက်များကို ဖြည့်ပါ';

  @override
  String get eventsJumpToToday => 'ယနေ့သို့ သွားမည်';

  @override
  String get eventsMayHaveBeenDeleted => 'ဖျက်ပြီးဖြစ်နိုင်ပါသည်။';

  @override
  String get eventsNewCategory => 'အမျိုးအစား အသစ်';

  @override
  String eventsNoEventsOn(String date) {
    return '$date တွင် Event မရှိပါ';
  }

  @override
  String get eventsNoResultsFound => 'ရလဒ် မတွေ့ပါ';

  @override
  String get eventsOccurrence => 'ထပ်ခါဖြစ်ရပ်';

  @override
  String get eventsOnlyThisOccurrenceRemoved => 'ဤတစ်ကြိမ်ကိုသာ ဖယ်ရှားပါမည်။';

  @override
  String get eventsPickAColor => 'အရောင် ရွေးပါ';

  @override
  String get eventsPickADate => 'ရက်စွဲ ရွေးမည်';

  @override
  String get eventsPickAnotherDay => 'အခြားနေ့ကို ရွေးပါ သို့မဟုတ် အသစ်ဖန်တီးပါ။';

  @override
  String get eventsReminderAtStart => 'စတင်ချိန်တွင်';

  @override
  String eventsReminderDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString ရက်';
  }

  @override
  String eventsReminderHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString နာရီ';
  }

  @override
  String eventsReminderMinutes(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString မိနစ်';
  }

  @override
  String get eventsRemoveReminder => 'သတိပေးချက် ဖယ်ရှားမည်';

  @override
  String get eventsReopenEvent => 'Event ကို ပြန်ဖွင့်မည်';

  @override
  String get eventsRepeatsDaily => 'နေ့စဉ် ထပ်သည်';

  @override
  String eventsRepeatsEveryNDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString ရက်တစ်ကြိမ် ထပ်သည်';
  }

  @override
  String eventsRepeatsEveryNMonths(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString လတစ်ကြိမ် ထပ်သည်';
  }

  @override
  String eventsRepeatsEveryNWeeks(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString ပတ်တစ်ကြိမ် ထပ်သည်';
  }

  @override
  String eventsRepeatsEveryNYears(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString နှစ်တစ်ကြိမ် ထပ်သည်';
  }

  @override
  String get eventsRepeatsMonthly => 'လစဉ် ထပ်သည်';

  @override
  String get eventsRepeatsWeekly => 'အပတ်စဉ် ထပ်သည်';

  @override
  String get eventsRepeatsYearly => 'နှစ်စဉ် ထပ်သည်';

  @override
  String get eventsResults => 'ရလဒ်များ';

  @override
  String get eventsSaveChanges => 'ပြောင်းလဲမှုများ သိမ်းမည်';

  @override
  String get eventsSaving => 'သိမ်းနေသည်…';

  @override
  String get eventsSearchEvents => 'Event များ ရှာမည်';

  @override
  String get eventsSearchPromptHint => 'ခေါင်းစဉ် သို့မဟုတ် ဖော်ပြချက် ရိုက်ထည့်ပါ';

  @override
  String get eventsTryDifferentKeyword => 'အခြားစကားလုံးဖြင့် ရှာကြည့်ပါ';

  @override
  String get failedToFetchHolidayConfig => 'ဆာဗာမှ holiday config ကို မရယူနိုင်ပါ။';

  @override
  String failedToInitializeApp(Object error) {
    return 'App ကို စတင်မရပါ:\n\n$error';
  }

  @override
  String get fetchRemoteConfigNowAndCheckAgain => 'Remote Config ကို ယခုရယူပြီး ပြန်စစ်မည်';

  @override
  String get forceRefreshHolidayConfigDescription => 'Remote Config မှ holiday override များကို force refresh လုပ်ပြီး သက်ရောက်စေမည်';

  @override
  String get forceRefreshUpdateConfig => 'Update Config ကို Force Refresh လုပ်မည်';

  @override
  String get general => 'အထွေထွေ';

  @override
  String get goBack => 'နောက်သို့ ပြန်သွားမည်';

  @override
  String get goToHome => 'ပင်မသို့ သွားမည်';

  @override
  String get go_to_today => 'ယနေ့သို့ သွားပါ';

  @override
  String get gregorianCalendarSystem => 'ဂရီဂေါရီယန် ပြက္ခဒိန်စနစ်';

  @override
  String get helpImproveBySharingAnalytics => 'အသုံးပြုမှု analytics မျှဝေခြင်းဖြင့် app ကိုတိုးတက်ကောင်းမွန်စေရန် ကူညီပါ';

  @override
  String get helpUsImprove => 'ပိုမိုကောင်းမွန်အောင် ကူညီပါ';

  @override
  String holidayConfigRefreshed(Object status, Object customCount, Object disabledCount) {
    return 'Holiday config ကို refresh လုပ်ပြီးပါပြီ ($status)။ Custom: $customCount, Disabled: $disabledCount';
  }

  @override
  String get holidayConfigRemote => 'အားလပ်ရက် ဆက်တင် (Remote)';

  @override
  String get holidays => 'ရုံးပိတ်ရက်များ';

  @override
  String get home => 'ပင်မ';

  @override
  String get homeWidgets => 'ပင်မ ဝစ်ဂျက်များ';

  @override
  String get home_screen_widget => 'ပင်မစခရင်ဝစ်ဂျက်';

  @override
  String get hours => 'နာရီ';

  @override
  String hoursValue(Object value) {
    return '$value နာရီ';
  }

  @override
  String get icon => 'အိုင်ကွန်';

  @override
  String get initializationErrorTitle => 'စတင်ခြင်း အမှား';

  @override
  String get julianCalendarSystem => 'ဂျူလီယန် ပြက္ခဒိန်စနစ်';

  @override
  String get language => 'ဘာသာစကား';

  @override
  String lastCheckedAt(Object time) {
    return 'နောက်ဆုံးစစ်ဆေးချိန်: $time';
  }

  @override
  String get later => 'နောက်မှ';

  @override
  String latestVersionWithBuild(Object version, Object build) {
    return 'နောက်ဆုံး: $version ($build)';
  }

  @override
  String get light => 'အလင်း';

  @override
  String get loading => 'လုပ်ဆောင်နေသည်...';

  @override
  String get loadingSettings => 'ဆက်တင်များကို ဖတ်နေသည်...';

  @override
  String get location => 'နေရာ';

  @override
  String get mahabote => 'မဟာဘုတ်';

  @override
  String get markAsPending => 'မပြီးသေးကြောင်း မှတ်မည်';

  @override
  String get markComplete => 'ပြီးဆုံးကြောင်း မှတ်မည်';

  @override
  String get matchSystemTheme => 'စနစ် Theme နှင့် ကိုက်ညီစေမည်';

  @override
  String get month => 'လ';

  @override
  String get months => 'လ';

  @override
  String get moon => 'လ';

  @override
  String get moon_phase => 'လအဆင့်';

  @override
  String get myanmar => 'မြန်မာ';

  @override
  String get myanmarCalendar => 'မြန်မာပြက္ခဒိန်';

  @override
  String get myanmar_era => 'မြန်မာခေတ် (ME)';

  @override
  String get nagahle => 'နဂါးခေါင်း';

  @override
  String get nakhat => 'နက္ခတ်';

  @override
  String get name => 'အမည်';

  @override
  String get never => 'မထပ်ပါ';

  @override
  String get newEvent => 'Event အသစ်';

  @override
  String get next_month => 'နောက်လ';

  @override
  String get nextYear => 'နောက်နှစ်';

  @override
  String get noChanges => 'ပြောင်းလဲမှုမရှိ';

  @override
  String get none => 'မရှိ';

  @override
  String get openSourceLicenses => 'Open Source လိုင်စင်များ';

  @override
  String get openStore => 'Store ဖွင့်မည်';

  @override
  String get others => 'အခြား';

  @override
  String get pageNotFound => 'စာမျက်နှာ မတွေ့ပါ';

  @override
  String get preferShanYear => 'ရှမ်းနှစ်ကို ဦးစားပေးမည်';

  @override
  String get englishWesternDates => 'အနောက်ရက်စွဲကို အင်္ဂလိပ်လို ပြမည်';

  @override
  String get englishWesternDatesDescription => 'အနောက်လအမည်နှင့် ဂဏန်းများကို အင်္ဂလိပ်လို (October 2026) ပြပါမည်။ မြန်မာရက်စွဲများမှာ မူလအတိုင်း ရှိပါမည်။';

  @override
  String get preferShanYearDescription => 'ရှမ်းဘာသာတွင် မြန်မာနှစ်အစား ရှမ်းနှစ်ကို ပြသမည်';

  @override
  String get previous_month => 'ယခင်လ';

  @override
  String get previousYear => 'ယခင်နှစ်';

  @override
  String get priority => 'ဦးစားပေးအဆင့်';

  @override
  String get privacyAndData => 'ကိုယ်ရေးကိုယ်တာ နှင့် ဒေတာ';

  @override
  String get privacyDataUsageDescription => 'ဤဒေတာကို app တိုးတက်စေရန်သာ အသုံးပြုပြီး တတိယပါတီများနှင့် မမျှဝေပါ။';

  @override
  String get privacyPolicy => 'ကိုယ်ရေးကိုယ်တာ မူဝါဒ';

  @override
  String get privacyPolicyContentHint => 'App privacy နှင့် policy အကြောင်းအရာများကို ဤနေရာတွင် ပြသမည်။';

  @override
  String get promoDataClearedRestartApp => 'Promo data ဖျက်ပြီးပါပြီ။ Onboarding ပြန်မြင်ရန် app ကို restart လုပ်ပါ။';

  @override
  String get refresh => 'ပြန်လည်ဆန်းသစ်မည်';

  @override
  String get releaseNotes => 'ပြောင်းလဲမှု မှတ်စုများ';

  @override
  String get reminders => 'သတိပေးချက်များ';

  @override
  String get repeat => 'ထပ်ခါထပ်ခါ';

  @override
  String get reset => 'ပြန်သတ်မှတ်မည်';

  @override
  String get resetAllSettings => 'ဆက်တင်အားလုံး ပြန်လည်သတ်မှတ်မည်';

  @override
  String get resetOnboardingAnnouncements => 'Onboarding နှင့် ကြေညာချက်များ ပြန်လည်စတင်ရန်';

  @override
  String get resetSettingsConfirmation => 'ဆက်တင်အားလုံးကို မူလတန်ဖိုးများသို့ ပြန်ထားမည်။ ဤလုပ်ဆောင်ချက်ကို နောက်ပြန်မဆုတ်နိုင်ပါ။';

  @override
  String get resetSettingsQuestion => 'ဆက်တင်များ ပြန်သတ်မှတ်မလား?';

  @override
  String get retry => 'ပြန်ကြိုးစားမည်';

  @override
  String get sabbath => 'ဥပုသ်';

  @override
  String get sasanaYearType => 'သာသနာနှစ် အမျိုးအစား';

  @override
  String get sasana_year => 'သာသနာနှစ်';

  @override
  String get save => 'သိမ်းမည်';

  @override
  String get select => 'ရွေးမည်';

  @override
  String get sendCrashReportsToHelpFixIssues => 'ပြဿနာများ ပြင်ဆင်နိုင်ရန် crash reports ပို့ပါ';

  @override
  String get settings => 'ဆက်တင်များ';

  @override
  String get settingsResetSuccessfully => 'ဆက်တင်များ ပြန်သတ်မှတ်ပြီးပါပြီ';

  @override
  String get share => 'မျှဝေမည်';

  @override
  String get showAnniversaryDays => 'နှစ်ပတ်လည်နေ့များ ပြ';

  @override
  String get showAstrology => 'နက္ခတ်ဗေဒ ပြ';

  @override
  String get showHolidays => 'ရုံးပိတ်ရက်များ ပြ';

  @override
  String get showMyanmarDates => 'မြန်မာ ရက်စွဲ ပြ';

  @override
  String get showSabbath => 'ဥပုသ် ပြ';

  @override
  String get showWesternDates => 'အနောက်တိုင်း ရက်စွဲ ပြ';

  @override
  String get somethingWentWrong => 'တစ်ခုခု မှားယွင်းသွားပါသည်';

  @override
  String get special_days => 'အထူးနေ့များ';

  @override
  String get system => 'စနစ်အတိုင်း';

  @override
  String get tags => 'တဂ်များ';

  @override
  String telegramUserLabel(Object userName) {
    return 'TG: $userName';
  }

  @override
  String get themeMode => 'Theme မုဒ်';

  @override
  String get theme_preset => 'ကြိုတင်သတ်မှတ်ထားသည့် အပြင်အဆင်များ';

  @override
  String get time => 'အချိန်';

  @override
  String get timezoneOffset => 'အချိန်ဇုန် ကွာဟချက်';

  @override
  String get timezoneOffsetExample => 'ဥပမာ - မြန်မာစံတော်ချိန် (UTC+6:30) အတွက် 6.5';

  @override
  String get title => 'ခေါင်းစဉ်';

  @override
  String get today => 'ယနေ့';

  @override
  String get tomorrow => 'မနက်ဖြန်';

  @override
  String get tryAgain => 'ထပ်ကြိုးစားမည်';

  @override
  String typeValue(Object value) {
    return 'အမျိုးအစား $value';
  }

  @override
  String get unableToOpenUpdatePage => 'အပ်ဒိတ် စာမျက်နှာကို မဖွင့်နိုင်ပါ။';

  @override
  String get unexpectedError => 'မမျှော်လင့်သော အမှား ဖြစ်ပွားခဲ့သည်';

  @override
  String get unknown => 'မသိရှိ';

  @override
  String get unsupportedPlatform => 'မထောက်ပံ့သော ပလက်ဖောင်း';

  @override
  String get upToDate => 'နောက်ဆုံးဗားရှင်း ဖြစ်သည်';

  @override
  String get update => 'အပ်ဒိတ်';

  @override
  String get updateAvailable => 'အပ်ဒိတ် ရနိုင်သည်';

  @override
  String get updateCheckDisabled => 'အပ်ဒိတ် စစ်ဆေးမှု ပိတ်ထားသည်';

  @override
  String get updateNow => 'ယခု အပ်ဒိတ်လုပ်မည်';

  @override
  String get updateRequired => 'အပ်ဒိတ် လိုအပ်သည်';

  @override
  String get updated => 'အပ်ဒိတ်လုပ်ပြီး';

  @override
  String get useCurrentRemoteConfigValues => 'လက်ရှိ remote config တန်ဖိုးများကို သုံးမည်';

  @override
  String versionLabel(Object version) {
    return 'ဗားရှင်း $version';
  }

  @override
  String get viewAllLicenses => 'လိုင်စင်အားလုံးကို ကြည့်ရန်';

  @override
  String get viewPrivacyPolicy => 'ကိုယ်ရေးကိုယ်တာ မူဝါဒကို ကြည့်ရန်';

  @override
  String get views => 'အမြင်များ';

  @override
  String get viewsDayViewSubtitle => 'တစ်ရက်အကြောင်း အားလုံး';

  @override
  String get viewsNextWeek => 'နောက်အပတ်';

  @override
  String get viewsPreviousWeek => 'ယခင်အပတ်';

  @override
  String get viewsThisWeek => 'ယခုအပတ်';

  @override
  String get viewsThisYear => 'ယခုနှစ်';

  @override
  String get viewsViewFullMonth => 'တစ်လလုံး ကြည့်မည်';

  @override
  String get viewsWeekViewSubtitle => 'မြန်မာရက်စွဲနှင့် လအခြေအနေပါ ခုနစ်ရက်';

  @override
  String get viewsYearViewSubtitle => 'ရုံးပိတ်ရက် အရေအတွက်နှင့် ၁၂ လလုံး';

  @override
  String get week => 'ရက်သတ္တပတ်';

  @override
  String get week_view => 'ရက်သတ္တပတ်မြင်ကွင်း';

  @override
  String get weekday => 'အပတ်စဉ်';

  @override
  String weekNumber(int number) {
    final intl.NumberFormat numberNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'ရက်သတ္တပတ် $numberString';
  }

  @override
  String get weeks => 'ရက်သတ္တပတ်';

  @override
  String get widgetSettings => 'ဝစ်ဂျက် ဆက်တင်များ';

  @override
  String get year => 'နှစ်';

  @override
  String get year_name => 'နှစ်အမည်';

  @override
  String get year_view => 'နှစ်မြင်ကွင်း';

  @override
  String get years => 'နှစ်';

  @override
  String get yesterday => 'မနေ့က';

  @override
  String get settingsAppLanguageFooter => 'မီနူး၊ ခလုတ်နှင့် စာတိုများ။';

  @override
  String get settingsCalendarLanguageFooter => 'ရက်စွဲ၊ လနှင့် နေ့အမည်၊ လဆန်း လဆုတ်၊ ရုံးပိတ်ရက်နှင့် လအခြေအနေများကို ဝီဂျက်များ အပါအဝင် အက်ပ်တစ်ခုလုံးတွင် ပြောင်းပေးသည်။';

  @override
  String get settingsCalendarGrid => 'ပြက္ခဒိန်ဇယား';

  @override
  String get settingsGridLayoutTab => 'အပြင်အဆင်';

  @override
  String get settingsGridThemeTab => 'အရောင်အသွေး';

  @override
  String get settingsGridFitNote => 'ပုံစံတိုင်း မျက်နှာပြင်နှင့် အံကိုက်ဖြစ်သည်။ အတန်းများသည် နေ့စာရွက်အပေါ်ရှိ ကျန်နေရာကို ယူသည်။';

  @override
  String get settingsGridThemeFooter => 'အရောင်အသွေးသည် လခေါင်းစဉ်၊ နေ့အမည်တန်းနှင့် ဇယားကို အရောင်ခြယ်ပြီး အပြင်အဆင်တိုင်းနှင့် အသုံးပြုနိုင်သည်။ နေ့စာရွက်သည် အက်ပ်အရောင်ကို ဆက်သုံးသည်။';

  @override
  String get settingsGridShowMotif => 'အလှဆင်ပုံ ပြရန်';

  @override
  String get gridAuspiceGood => 'ရက်ကောင်း';

  @override
  String get gridAuspiceCareful => 'သတိ';

  @override
  String get gridLayoutAlmanacTitle => 'ပြက္ခဒိန်စုံ';

  @override
  String get gridLayoutAlmanacDescription => 'လရက်၊ လဝန်း၊ ရုံးပိတ်ရက်နှင့် ပွဲများ၊ ဥပုသ်နှင့် ရက်ကောင်း၊ သတိထားရန်ရက်ကို အရောင်တန်းဖြင့် ပြသည်။';

  @override
  String get gridLayoutMonthRegionsTitle => 'မြန်မာလများ';

  @override
  String get gridLayoutMonthRegionsDescription => 'မြန်မာလတစ်လစီကို အရောင်ဖြင့် ခွဲပြပြီး လစသည့်နေရာတွင် လအမည်ပြသည်။';

  @override
  String get gridLayoutFocusWeekTitle => 'ရွေးထားသောအပတ်';

  @override
  String get gridLayoutFocusWeekDescription => 'ရွေးထားသောအပတ်အောက်တွင် ထိုနေ့၏ အသေးစိတ်ကို ဖွင့်ပြသည်။';

  @override
  String get gridLayoutAuspiceTitle => 'ရက်ကောင်းရက်ဆိုး';

  @override
  String get gridLayoutAuspiceDescription => 'ရက်ရာဇာ၊ ပြဿဒါးနှင့် အခြားဗေဒင်ရက်များအလိုက် နေ့များကို အရောင်ခွဲပြသည်။';

  @override
  String get gridLayoutMoonBandTitle => 'လဝန်းတန်း';

  @override
  String get gridLayoutMoonBandDescription => 'အပတ်တိုင်းအောက်တွင် လဝန်းအလင်းကို အရောင်တန်းဖြင့် ပြပြီး လပြည့်တွင် အလင်းဆုံး။';

  @override
  String get gridLayoutHeroTodayTitle => 'ယနေ့ကတ်';

  @override
  String get gridLayoutHeroTodayDescription => 'ရွေးထားသောနေ့ကို ကတ်ကြီးဖြင့် လ၏အောက်တွင် ပြသည်။';

  @override
  String get gridLayoutWeekRibbonsTitle => 'အပတ်ကတ်များ';

  @override
  String get gridLayoutWeekRibbonsDescription => 'အပတ်တစ်ပတ်စီကို ကတ်တစ်ခုဖြင့် ပြပြီး ပွဲများကို နေ့အောက်တွင် အတန်းဖြင့် ပြသည်။';

  @override
  String get gridLayoutDetailedTitle => 'အသေးစိတ်';

  @override
  String get gridLayoutDetailedDescription => 'နေ့တိုင်းတွင် လရက်၊ ရုံးပိတ်ရက်အမည်၊ လဝန်းနှင့် ပွဲများ။';

  @override
  String get gridLayoutCleanTitle => 'ရှင်းလင်း';

  @override
  String get gridLayoutCleanDescription => 'ရက်စွဲကို ဦးစားပေး၍ လပြည့်၊ လကွယ်နေ့တွင်သာ လဝန်းပြသည်။';

  @override
  String get gridLayoutClassicTitle => 'ဂန္ထဝင်';

  @override
  String get gridLayoutClassicDescription => 'မူလ အကွက်များနှင့် အရောင်စက်များ။';

  @override
  String get gridLayoutDetailedV2Title => 'အသေးစိတ် ၂';

  @override
  String get gridLayoutDetailedV2Description => 'အသေးစိတ်ကို ပိုငြိမ်စေသည်။ မျဉ်းမပါ၊ လပြည့်၊ လကွယ်နေ့တွင်သာ လဝန်းပြသည်။';

  @override
  String get gridLayoutLunarFirstTitle => 'လရက် ဦးစား';

  @override
  String get gridLayoutLunarFirstDescription => 'လရက်ကို ကြီးကြီး၊ ရက်စွဲကို ထောင့်တွင် သေးသေး ပြသည်။';

  @override
  String get gridLayoutMinimalTitle => 'အနည်းဆုံး';

  @override
  String get gridLayoutMinimalDescription => 'ရက်စွဲနှင့် အခြေအနေပြ စက်တစ်ခု။';

  @override
  String get gridLayoutMoonStripTitle => 'လဝန်းတန်း';

  @override
  String get gridLayoutMoonStripDescription => 'နေ့တိုင်းတွင် ထိုညရဲ့ လဝန်း။';

  @override
  String get gridLayoutAgendaTitle => 'အစီအစဉ်';

  @override
  String get gridLayoutAgendaDescription => 'ပွဲအမည်များနှင့် ရုံးပိတ်ရက်များကို ရက်ကွက်ထဲတွင် ပြသည်။';

  @override
  String get gridLayoutClassicPrintTitle => 'နံရံပြက္ခဒိန်';

  @override
  String get gridLayoutClassicPrintDescription => 'နံရံကပ်ပြက္ခဒိန်ကဲ့သို့ မျဉ်းကြောင်းဇယား။';

  @override
  String get gridLayoutTilesTitle => 'အကွက်များ';

  @override
  String get gridLayoutTilesDescription => 'နေ့တိုင်း ကတ်တစ်ခု၊ ရုံးပိတ်ရက်နှင့် ဥပုသ်နေ့ကို အရောင်ခြယ်ထားသည်။';

  @override
  String get gridLayoutMoonlightTitle => 'လရောင်';

  @override
  String get gridLayoutMoonlightDescription => 'လပြည့်နီးလေ ရက်ကွက်များ ပိုလင်းလေ။';

  @override
  String get gridLayoutSplitTitle => 'ထောင့်ဖြတ်';

  @override
  String get gridLayoutSplitDescription => 'ရက်စွဲနှင့် လရက်ကို ထောင့်ဖြတ်မျဉ်းဖြင့် ခွဲပြသည်။';

  @override
  String get gridLayoutPosterTitle => 'ပိုစတာ';

  @override
  String get gridLayoutPosterDescription => 'အဝေးမှ ဖတ်နိုင်သော ကြီးမားထင်ရှားသည့် ဂဏန်းများ။';

  @override
  String get gridLayoutMoonRingTitle => 'လဝန်းကွင်း';

  @override
  String get gridLayoutMoonRingDescription => 'ရက်စွဲတိုင်းကို ဝိုင်းထားသော ကွင်းသည် လရောင်ဖြင့် ပြည့်လာသည်။';

  @override
  String get gridLayoutAstrologyTitle => 'ဗေဒင်';

  @override
  String get gridLayoutAstrologyDescription => 'ဗေဒင်ရက်များနှင့် ရုံးပိတ်ရက်များကို တံဆိပ်များဖြင့် ပြသည်။';

  @override
  String get gridThemeAppTitle => 'အက်ပ်အရောင်';

  @override
  String get gridThemeAppDescription => 'အက်ပ်၏ မူလအရောင်များ။';

  @override
  String get gridThemePagodaTitle => 'စေတီ';

  @override
  String get gridThemePagodaDescription => 'ဘုရားကျောင်း နို့နှစ်ရောင်၊ ရွှေနီရောင်နှင့် စေတီရွှေရောင်။';

  @override
  String get gridThemeJadeTitle => 'ကျောက်စိမ်း';

  @override
  String get gridThemeJadeDescription => 'အဖြူရောင်ပေါ်ရှိ ကျောက်စိမ်းရောင်နှင့် တံဆိပ်တုံး။';

  @override
  String get gridThemeLacquerTitle => 'ယွန်းထည်';

  @override
  String get gridThemeLacquerDescription => 'ယွန်းအနက်၊ ဟင်္သပဒါးနီနှင့် ရွှေဆိုင်း။';

  @override
  String get gridThemeThadingyutTitle => 'သီတင်းကျွတ်';

  @override
  String get gridThemeThadingyutDescription => 'နေ့တွင် မီးပုံးစက္ကူရောင်၊ ညတွင် မဲနယ်ပြာရောင်။';

  @override
  String get gridThemeThingyanTitle => 'သင်္ကြန်';

  @override
  String get gridThemeThingyanDescription => 'ရေပက်ပြာရောင်နှင့် ပိတောက်ဝါရောင်။';

  @override
  String get gridThemeBotanicalTitle => 'သစ်ပင်ပန်းမန်';

  @override
  String get gridThemeBotanicalDescription => 'စက္ကူပေါ်ရှိ ခြောက်သွေ့သစ်ရွက် စိမ်းရောင်များ။';

  @override
  String get gridThemeMonsoonTitle => 'မိုးရာသီ';

  @override
  String get gridThemeMonsoonDescription => 'မိုးရာသီ မီးခိုးပြာရောင်နှင့် သံချေးရောင်။';

  @override
  String get gridThemeTidewaterTitle => 'ဒီရေ';

  @override
  String get gridThemeTidewaterDescription => 'ပင်လယ်ဖန်ရောင်နှင့် စိမ်းပြာရင့်ရောင်။';

  @override
  String get gridThemeMorningPourTitle => 'မနက်ခင်း ကော်ဖီ';

  @override
  String get gridThemeMorningPourDescription => 'စောစောထသူများအတွက် ကော်ဖီနှင့် နို့ရောင်။';

  @override
  String get gridThemeDeepFieldTitle => 'ကြယ်စုံည';

  @override
  String get gridThemeDeepFieldDescription => 'ညနေခင်း ခရမ်းနုရောင်၊ ညတွင် အာကာသနက်ရောင်။';

  @override
  String get gridThemeMoonlightTitle => 'လရောင်';

  @override
  String get gridThemeMoonlightDescription => 'ငွေပြာရောင်နှင့် လရွှေရောင်။';

  @override
  String get gridThemeNightChartTitle => 'ညဇာတာ';

  @override
  String get gridThemeNightChartDescription => 'ခရမ်းရောင်မင်နှင့် ရှေးရွှေရောင်။';

  @override
  String settingsGridDefault(String description) {
    return 'မူလ · $description';
  }

  @override
  String get settingsCalendarStudioValue => 'ဒီဇိုင်းဆွဲ၍ ပုံနှိပ်ရန်';

  @override
  String get settingsShowInCalendar => 'ပြက္ခဒိန်တွင် ပြရန်';

  @override
  String get settingsDates => 'ရက်စွဲများ';

  @override
  String get settingsUseDeviceTimezone => 'စက်၏ အချိန်ဇုန်ကို သုံးရန်';

  @override
  String get settingsRefreshHolidayData => 'အားလပ်ရက် ဒေတာ ပြန်ယူရန်';

  @override
  String get settingsDebugBuildsOnly => 'Debug build များတွင်သာ။';

  @override
  String get settingsCustomColours => 'စိတ်ကြိုက် အရောင်များ…';

  @override
  String settingsThemePresetDefault(String name) {
    return '$name (မူလ)';
  }

  @override
  String get settingsAppStyle => 'အက်ပ် ပုံစံ';

  @override
  String get settingsAppStyleAutomatic => 'အလိုအလျောက်';

  @override
  String get settingsAppStyleClear => 'Clear';

  @override
  String get settingsAppStyleMaterial => 'Material';

  @override
  String settingsAppStyleFooter(String style) {
    return 'အလိုအလျောက်သည် Android တွင် Material ကို၊ iPhone၊ iPad၊ Mac နှင့် web တွင် Clear ကို သုံးသည် (ဤနေရာတွင်: $style)။ အရောင်နှင့် အကြောင်းအရာ မပြောင်းဘဲ ဘား၊ စာရင်းနှင့် ခလုတ်များသာ ပြောင်းသည်။';
  }

  @override
  String get settingsAppIcon => 'အက်ပ် အိုင်ကွန်';

  @override
  String get settingsChooseAppIcon => 'အက်ပ် အိုင်ကွန် ရွေးရန်';

  @override
  String get settingsChooseAppIconSubtitle => 'နှစ်သက်ရာ launcher အိုင်ကွန် ပုံစံကို ရွေးပါ။';

  @override
  String get settingsAppIconApplying => 'ခဏစောင့်ပါ၊ အက်ပ် အိုင်ကွန် ပြောင်းနေသည်...';

  @override
  String get settingsAppIconUnsupported => 'ဤနေရာတွင် အက်ပ် အိုင်ကွန် ပြောင်း၍ မရပါ။';

  @override
  String get settingsAppIconFailed => 'အက်ပ် အိုင်ကွန် ပြောင်း၍ မရပါ။';

  @override
  String get settingsAppIconUpdated => 'အက်ပ် အိုင်ကွန် ပြောင်းပြီးပါပြီ။';

  @override
  String get settingsAppIconCurrent => 'လက်ရှိ အိုင်ကွန်';

  @override
  String get settingsAppIconTapApply => 'ဤအိုင်ကွန်ကို သုံးရန် အသုံးပြုမည် ကိုနှိပ်ပါ';

  @override
  String get settingsAppIconActive => 'သုံးနေသည်';

  @override
  String get settingsAppIconCurrentShort => 'လက်ရှိ';

  @override
  String get settingsAppIconStandard => 'ပုံမှန် အိုင်ကွန်';

  @override
  String get settingsAppIconAlternate => 'အစားထိုး အိုင်ကွန်';

  @override
  String get appIconMoon => 'နေဝင်ချိန်';

  @override
  String get appIconForest => 'ကျောက်စိမ်း';

  @override
  String get appIconMinimalFlat => 'စက္ကူ';

  @override
  String get appIconPremiumDark => 'သန်းခေါင်';

  @override
  String get appIconTraditionalMyanmar => 'ယွန်းထည်';

  @override
  String get languageZawgyi => 'ဇော်ဂျီ';

  @override
  String get languageMon => 'မွန်';

  @override
  String get languageShan => 'ရှမ်း';

  @override
  String get languageKaren => 'ကရင်';

  @override
  String get customColorsTitle => 'ကိုယ်ပိုင်အရောင်များ';

  @override
  String get customColorsAccent => 'အဓိကအရောင်';

  @override
  String get customColorsAccentFooter => 'အခြားအရောင်များကို ဤအရောင်မှ အလင်းနှင့် အမှောင် နှစ်မျိုးလုံးအတွက် ဖန်တီးပေးသည်။';

  @override
  String get customColorsMore => 'နောက်ထပ်အရောင်များ…';

  @override
  String get customColorsPreview => 'အစမ်းကြည့်ရန်';

  @override
  String get customColorsAdvanced => 'အဆင့်မြင့်';

  @override
  String get customColorsAdvancedFooter => 'အရောင်တစ်ခုချင်းကို ကိုယ်တိုင် သတ်မှတ်နိုင်သည်။ အဓိကအရောင် ပြောင်းလျှင် ဤအရောင်များ ပြန်ရှင်းသွားမည်။';

  @override
  String get customColorsReset => 'မူလပုံစံသို့ ပြန်ထားမည်';

  @override
  String customColorsResetMessage(String preset) {
    return 'ကိုယ်ပိုင်အရောင်များကို ဖယ်ရှားပြီး $preset ကို ပြန်သုံးမည်။';
  }

  @override
  String get customColorsPickTitle => 'အရောင်ရွေးရန်';

  @override
  String get customColorPrimary => 'အဓိက';

  @override
  String get customColorOnPrimary => 'အဓိကပေါ်ရှိ စာ';

  @override
  String get customColorSecondary => 'ဒုတိယ';

  @override
  String get customColorOnSecondary => 'ဒုတိယပေါ်ရှိ စာ';

  @override
  String get customColorTertiary => 'တတိယ';

  @override
  String get customColorOnTertiary => 'တတိယပေါ်ရှိ စာ';

  @override
  String get customColorError => 'အမှား';

  @override
  String get customColorOnError => 'အမှားပေါ်ရှိ စာ';

  @override
  String get customColorSurface => 'နောက်ခံ';

  @override
  String get customColorOnSurface => 'နောက်ခံပေါ်ရှိ စာ';

  @override
  String get done => 'ပြီးပြီ';

  @override
  String get widgetsStyle => 'ပုံစံ';

  @override
  String get widgetsStyleFooter => 'ဝစ်ဂျက်အသစ်များသည် ဤပုံစံဖြင့် စတင်မည်။ ဝစ်ဂျက်တစ်ခုကိုသာ ပြောင်းလိုလျှင် ၎င်းကို ဖိထားပြီး Edit Widget (iPhone) သို့မဟုတ် Reconfigure (Android) ကို ရွေးပါ။';

  @override
  String get widgetStyleApp => 'အက်ပ်အတိုင်း';

  @override
  String get widgetStyleAppDescription => 'အက်ပ်၏ အရောင်များ၊ စနစ်အလိုက် အလင်း သို့မဟုတ် အမှောင်။';

  @override
  String get widgetStylePlain => 'ရိုးရိုး';

  @override
  String get widgetStylePlainDescription => 'အဖြူအမည်း၊ ပိတ်ရက်များ အနီရောင်။';

  @override
  String get widgetsShow => 'ဝစ်ဂျက်တွင် ပြရန်';

  @override
  String get widgetsCountdown => 'ရေတွက်မည့်နေ့';

  @override
  String get widgetCountdownFullMoon => 'နောက်လပြည့်';

  @override
  String get widgetCountdownNewMoon => 'နောက်လကွယ်';

  @override
  String get widgetCountdownSabbath => 'နောက်ဥပုသ်';

  @override
  String get widgetCountdownThingyan => 'သင်္ကြန်';

  @override
  String get widgetsOnScreen => 'ပင်မစာမျက်နှာပေါ်တွင်';

  @override
  String widgetsInstalled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ဝစ်ဂျက် $count ခု',
      zero: 'မရှိသေးပါ',
    );
    return '$_temp0';
  }

  @override
  String get widgetsInstalledTitle => 'ထည့်ထားသော ဝစ်ဂျက်';

  @override
  String get widgetsRefresh => 'ဝစ်ဂျက်များ ပြန်ဆွဲရန်';

  @override
  String get widgetsRefreshed => 'ဝစ်ဂျက်များ ပြန်ဆွဲပြီးပါပြီ';

  @override
  String get widgetsHowToAdd => 'ဝစ်ဂျက် ထည့်နည်း';

  @override
  String get widgetsHowToAddIos => 'ပင်မစာမျက်နှာ၏ နေရာလွတ်ကို ဖိထားပြီး Edit၊ ထို့နောက် Add Widget ကို နှိပ်ကာ Myanmar Calendar ကို ရှာပါ။ Lock Screen အတွက် ၎င်းကို ဖိထားပြီး Customize ကို နှိပ်ပါ။';

  @override
  String get widgetsHowToAddAndroid => 'ပင်မစာမျက်နှာ၏ နေရာလွတ်ကို ဖိထားပြီး Widgets ကို နှိပ်ကာ Myanmar Calendar ကို ရှာပါ။ အရွယ်အစားပြောင်းရန် ဝစ်ဂျက်ကို ဆွဲပါ။';

  @override
  String widgetsLanguageNote(String language) {
    return 'ဝစ်ဂျက်များသည် ပြက္ခဒိန်ဘာသာစကား ($language) ကို သုံးသည်။';
  }

  @override
  String get widgetsAddToHome => 'ပင်မစာမျက်နှာသို့ ထည့်ရန်';

  @override
  String get widgetsAddToHomeFooter => 'မည်သည့်နေရာတွင် ထားမည်ကို launcher က မေးပါမည်။ ထိုနေရာတွင် အရွယ်အစား ပြောင်းနိုင်သည်။';

  @override
  String get widgetKindToday => 'ယနေ့';

  @override
  String get widgetKindMoon => 'လ';

  @override
  String get widgetKindMonth => 'လ ပြက္ခဒိန်';

  @override
  String get widgetKindWeek => 'ရက်သတ္တပတ်';

  @override
  String get widgetKindComingUp => 'လာမည့်နေ့များ';

  @override
  String get widgetKindAgenda => 'ပွဲစဉ်များ';

  @override
  String get widgetKindCountdown => 'ရက်ရေတွက်';

  @override
  String get widgetKindAstrology => 'ရက်ကောင်း ရက်ဆိုး';

  @override
  String get widgetKindYear => 'မြန်မာနှစ်';

  @override
  String get holidayNameNewYear => 'နှစ်သစ်ကူးနေ့';

  @override
  String get holidayAboutNewYear => 'ခရစ်နှစ်သစ်၏ ပထမဆုံးနေ့ ဖြစ်ပြီး ၂၀၁၈ မှ ၂၀၂၁ ခုနှစ်အထိနှင့် ၂၀၂၅ ခုနှစ်မှစ၍ ရုံးပိတ်ရက် ဖြစ်သည်။';

  @override
  String get holidayNameIndependence => 'လွတ်လပ်ရေးနေ့';

  @override
  String get holidayAboutIndependence => '၁၉၄၈ ခုနှစ် ဇန်နဝါရီ ၄ ရက်တွင် ဗြိတိသျှ ကိုလိုနီ အုပ်ချုပ်မှုမှ လွတ်လပ်ရေး ရရှိခဲ့ခြင်းကို အထိမ်းအမှတ်ပြုသည်။ နိုင်ငံအနှံ့ အလံလွှင့်ထူကာ ပွဲတော်များ၊ အားကစားပြိုင်ပွဲများ ကျင်းပကြသည်။';

  @override
  String get holidayNameUnion => 'ပြည်ထောင်စုနေ့';

  @override
  String get holidayAboutUnion => '၁၉၄၇ ခုနှစ် ဖေဖော်ဝါရီ ၁၂ ရက်တွင် ဗမာ၊ ရှမ်း၊ ကချင်၊ ချင်း ခေါင်းဆောင်များ ပြည်ထောင်စု ထူထောင်ရန် သဘောတူခဲ့သည့် ပင်လုံစာချုပ်ကို အောက်မေ့သည်။';

  @override
  String get holidayNamePeasants => 'တောင်သူလယ်သမားနေ့';

  @override
  String get holidayAboutPeasants => 'နိုင်ငံ၏ စားနပ်ရိက္ခာကို စိုက်ပျိုးထုတ်လုပ်ပေးသော တောင်သူလယ်သမားများကို ဂုဏ်ပြုသည့်နေ့ ဖြစ်ပြီး မတ်လ ၂ ရက်နေ့တွင် ကျရောက်သည်။';

  @override
  String get holidayNameResistance => 'တော်လှန်ရေးနေ့';

  @override
  String get holidayAboutResistance => '၁၉၄၅ ခုနှစ် မတ်လ ၂၇ ရက်တွင် စတင်ခဲ့သော ဂျပန်ဖက်ဆစ် တော်လှန်ရေးကို အောက်မေ့သည့်နေ့ ဖြစ်သည်။ တပ်မတော်နေ့ ဟုလည်း ခေါ်သည်။';

  @override
  String get holidayNameLabour => 'အလုပ်သမားနေ့';

  @override
  String get holidayAboutLabour => 'မေလ ၁ ရက်နေ့တွင် ကျရောက်သော အပြည်ပြည်ဆိုင်ရာ အလုပ်သမားနေ့ ဖြစ်ပြီး လုပ်သားပြည်သူများကို ဂုဏ်ပြုသည်။';

  @override
  String get holidayNameMartyrs => 'အာဇာနည်နေ့';

  @override
  String get holidayAboutMartyrs => '၁၉၄၇ ခုနှစ် ဇူလိုင် ၁၉ ရက်တွင် လုပ်ကြံခံခဲ့ရသော ဗိုလ်ချုပ်အောင်ဆန်းနှင့် အစိုးရအဖွဲ့ဝင်များကို အောက်မေ့သည်။ နံနက် ၁၀ နာရီ ၃၇ မိနစ်တွင် ဥဩဆွဲ၍ ငြိမ်သက်စွာ ဂါရဝပြုကြသည်။';

  @override
  String get holidayNameNationalDay => 'အမျိုးသားနေ့';

  @override
  String get holidayAboutNationalDay => 'ကိုလိုနီ ပညာရေးဥပဒေကို ဆန့်ကျင်ခဲ့သော ၁၉၂၀ ပြည့်နှစ် ပထမ ကျောင်းသားသပိတ်ကို အောက်မေ့သည့်နေ့ ဖြစ်သည်။ တန်ဆောင်မုန်း လဆုတ် ၁၀ ရက်နေ့တွင် ကျရောက်သည်။';

  @override
  String get holidayNameNewYearsEve => 'နှစ်ကုန်ရက်';

  @override
  String get holidayAboutNewYearsEve => 'ခရစ်နှစ်၏ နောက်ဆုံးနေ့ ဖြစ်သည်။ ၂၀၁၇ မှ ၂၀၂၁ ခုနှစ်အထိ ရုံးပိတ်ရက် ဖြစ်ခဲ့ပြီး ယခုအခါ အစိုးရက ဆက်တိုက်ပိတ်ရက် အဖြစ် ထည့်သွင်းသည့် နှစ်များတွင်သာ ပိတ်ရက် ဖြစ်သည်။';

  @override
  String get holidayNamePublicHoliday => 'ရုံးပိတ်ရက်';

  @override
  String get holidayAboutPublicHoliday => 'အစိုးရက ထပ်မံ ကြေညာသော ရုံးပိတ်ရက် ဖြစ်ပြီး စနေ၊ တနင်္ဂနွေနှင့် တိုက်ဆိုင်သော ရုံးပိတ်ရက်အစား ပေးလေ့ရှိသည်။';

  @override
  String get holidayNameTabaung => 'တပေါင်းလပြည့်နေ့';

  @override
  String get holidayAboutTabaung => 'မြန်မာနှစ်၏ နောက်ဆုံးလ ဖြစ်သော တပေါင်းလ၏ လပြည့်နေ့ ဖြစ်သည်။ နိုင်ငံအနှံ့ ဘုရားပွဲတော်များ ကျင်းပကြပြီး ရွှေတိဂုံဘုရားပွဲသည် အထင်ရှားဆုံး ဖြစ်သည်။';

  @override
  String get holidayNameBuddhaDay => 'ကဆုန်လပြည့် ဗုဒ္ဓနေ့';

  @override
  String get holidayAboutBuddhaDay => 'ကဆုန်လပြည့်နေ့သည် မြတ်စွာဘုရား ဖွားမြင်တော်မူခြင်း၊ ဘုရားဖြစ်တော်မူခြင်းနှင့် ပရိနိဗ္ဗာန်စံဝင်တော်မူခြင်းကို အထိမ်းအမှတ်ပြုသည်။ ဘုရားများရှိ ဗောဓိညောင်ပင်များကို ရေသွန်းလောင်းကြသည်။';

  @override
  String get holidayNameLentStart => 'ဝါဆိုလပြည့် ဓမ္မစကြာနေ့';

  @override
  String get holidayAboutLentStart => 'ဝါဆိုလပြည့်နေ့တွင် သုံးလကြာ ဝါတွင်းကာလ စတင်သည်။ ရဟန်းတော်များ ကျောင်းတွင် ဝါကပ်ကြပြီး လူအများ သီလ ပိုမို စောင့်ထိန်းကြသည်။';

  @override
  String get holidayNameThadingyut => 'သီတင်းကျွတ် မီးထွန်းပွဲ';

  @override
  String get holidayAboutThadingyut => 'သီတင်းကျွတ်လပြည့်နေ့တွင် သုံးလကြာ ဝါတွင်းကာလ ကုန်ဆုံးသည်။ အိမ်များနှင့် ဘုရားများကို သုံးညတိုင်တိုင် ဆီမီး၊ မီးအိမ်များ ထွန်းညှိကြပြီး လူငယ်များက မိဘ၊ ဆရာသမားနှင့် သက်ကြီးဝါကြီးများကို ကန်တော့ကြသည်။';

  @override
  String get holidayNameTazaungdaing => 'တန်ဆောင်တိုင်';

  @override
  String get holidayAboutTazaungdaing => 'တန်ဆောင်မုန်းလပြည့်နေ့သည် ကထိန်ကာလ ပြီးဆုံးရာ မီးထွန်းပွဲတော် ဖြစ်သည်။ တောင်ကြီးတွင် မီးပုံးပျံပွဲ ကျင်းပပြီး ညလုံးပေါက် မသိုးသင်္ကန်း ရက်လုပ်ပြိုင်ပွဲများ ကျင်းပကြသည်။';

  @override
  String get holidayNameChristmas => 'ခရစ္စမတ်';

  @override
  String get holidayAboutChristmas => 'ခရစ်ယာန်များက ဒီဇင်ဘာ ၂၅ ရက်နေ့တွင် ယေရှုခရစ် မွေးဖွားခြင်းကို ကျင်းပကြသည်။';

  @override
  String get holidayNameDiwali => 'ဒီဝါလီ';

  @override
  String get holidayAboutDiwali => 'ဟိန္ဒူဘာသာဝင်တို့၏ မီးထွန်းပွဲတော် ဖြစ်ပြီး ဆီမီးများ ထွန်းညှိကာ မုန့်များ ဝေငှ၍ ဆုတောင်းကြသည်။';

  @override
  String get holidayNameEidAlAdha => 'အိဒ်နေ့ (Eid al-Adha)';

  @override
  String get holidayAboutEidAlAdha => 'ဟဂ်ျခရီး ပြီးဆုံးချိန်တွင် ကျင်းပသော မွတ်စလင်တို့၏ ပူဇော်ပွဲ ဖြစ်သည်။ ရက်စွဲသည် အစ္စလာမ် ပြက္ခဒိန်အတိုင်း ပြောင်းလဲသည်။';

  @override
  String get holidayNameGoodFriday => 'သောကြာနေ့ကြီး';

  @override
  String get holidayAboutGoodFriday => 'ထမြောက်ရာနေ့ မတိုင်မီ သောကြာနေ့တွင် ယေရှုခရစ် လက်ဝါးကပ်တိုင်ပေါ်တွင် အသေခံခြင်းကို ခရစ်ယာန်များ အောက်မေ့ကြသည်။';

  @override
  String get holidayNameEaster => 'ထမြောက်ရာနေ့';

  @override
  String get holidayAboutEaster => 'ယေရှုခရစ် ရှင်ပြန်ထမြောက်ခြင်းကို ခရစ်ယာန်များ ကျင်းပကြသည်။';

  @override
  String get holidayNameEidAlFitr => 'အိဒ်နေ့ (Eid al-Fitr)';

  @override
  String get holidayAboutEidAlFitr => 'ရမ်ဇာန် ဥပုသ်လ ကုန်ဆုံးချိန်တွင် ကျင်းပသော မွတ်စလင်တို့၏ ပွဲတော် ဖြစ်သည်။ ရက်စွဲသည် အစ္စလာမ် ပြက္ခဒိန်အတိုင်း ပြောင်းလဲသည်။';

  @override
  String get holidayNameMahathamaya => 'မဟာသမယနေ့';

  @override
  String get holidayAboutMahathamaya => 'နယုန်လပြည့်နေ့တွင် မြတ်စွာဘုရား နတ်ဗြဟ္မာ အစည်းအဝေးကြီးအား မဟာသမယသုတ်ကို ဟောကြားတော်မူခဲ့ခြင်းကို အောက်မေ့သည်။';

  @override
  String get holidayNameGarudhamma => 'ဂရုဓမ္မနေ့';

  @override
  String get holidayAboutGarudhamma => 'ဝါတွင်းအတွင်း ကျရောက်သော တော်သလင်းလပြည့် ဥပုသ်နေ့ ဖြစ်ပြီး ဘုရားများတွင် သီလယူခြင်း၊ လှူဒါန်းခြင်းများ ပြုကြသည်။';

  @override
  String get holidayNameMetta => 'မေတ္တာနေ့';

  @override
  String get holidayAboutMetta => 'ဝါခေါင်လပြည့်နေ့ ဖြစ်ပြီး မေတ္တာ ပွားများရန် အထူးသတ်မှတ်ထားသောနေ့ ဖြစ်သည်။';

  @override
  String get holidayNameThingyan => 'သင်္ကြန်နှင့် နှစ်ဆန်းတစ်ရက်';

  @override
  String get holidayAboutThingyan => 'မြန်မာနှစ်ကုန်တွင် ကျင်းပသော ရေသဘင်ပွဲတော် ဖြစ်ပြီး အကြိုနေ့၊ အကျနေ့၊ အကြတ်နေ့၊ အတက်နေ့ ပြီးနောက် နှစ်ဆန်းတစ်ရက်နေ့ ရောက်ရှိသည်။ နှစ်ဟောင်း၏ အညစ်အကြေးများ ဆေးကြောရန် ရေပက်ကြပြီး ပွဲတော်ကာလနှင့် နှစ်ဆန်းရက်များတွင် ရုံးများ ပိတ်သည်။';

  @override
  String get holidayNameKarenNewYear => 'ကရင်နှစ်သစ်ကူးနေ့';

  @override
  String get holidayAboutKarenNewYear => 'ပြာသိုလဆန်း ၁ ရက်နေ့တွင် ကျရောက်သော ကရင်နှစ်သစ်ကူးနေ့ ဖြစ်ပြီး ရိုးရာ ကခုန်ဖျော်ဖြေမှုများဖြင့် ကျင်းပကြသည်။';

  @override
  String get holidayNameChineseNewYear => 'တရုတ်နှစ်သစ်ကူး';

  @override
  String get holidayAboutChineseNewYear => 'တရုတ်လူမျိုးများ မိသားစု စုံညီကြပြီး ခြင်္သေ့က၊ အနီရောင် စာအိတ်များဖြင့် ကျင်းပကြသော နှစ်သစ်ကူးပွဲ ဖြစ်သည်။';

  @override
  String get holidayNameShanNewYear => 'ရှမ်းနှစ်သစ်ကူး';

  @override
  String get holidayAboutShanNewYear => 'နတ်တော်လဆန်း ၁ ရက်နေ့တွင် ကျရောက်သော ရှမ်းနှစ်သစ်ကူးနေ့ ဖြစ်သည်။';

  @override
  String get holidayNameTaungpyone => 'တောင်ပြုန်းပွဲတော်';

  @override
  String get holidayAboutTaungpyone => 'မန္တလေးအနီး တောင်ပြုန်း၌ ဝါခေါင်လတွင် ကျင်းပသော တောင်ပြုန်း မင်းညီနောင် နတ်ပွဲတော် ဖြစ်သည်။';

  @override
  String get holidayNameYadanagu => 'ရတနာ့ဂူပွဲတော်';

  @override
  String get holidayAboutYadanagu => 'အမရပူရအနီး ရတနာ့ဂူ၌ တော်သလင်းလတွင် ကျင်းပသော ပုပ္ပါးမယ်တော် နတ်ပွဲတော် ဖြစ်သည်။';

  @override
  String get holidayNameMonNational => 'မွန်အမျိုးသားနေ့';

  @override
  String get holidayAboutMonNational => 'တပို့တွဲလပြည့်ကျော် ၁ ရက်နေ့တွင် ကျရောက်ပြီး ဟံသာဝတီ (ပဲခူး) တည်ထောင်ခြင်းကို အောက်မေ့သည့် မွန်အမျိုးသားနေ့ ဖြစ်သည်။';

  @override
  String get holidayNameMothers => 'အမေများနေ့';

  @override
  String get holidayAboutMothers => 'မိခင်များကို ကျေးဇူးတင်ဂုဏ်ပြုသည့်နေ့ ဖြစ်သည်။';

  @override
  String get holidayNameFathers => 'အဖေများနေ့';

  @override
  String get holidayAboutFathers => 'ဖခင်များကို ကျေးဇူးတင်ဂုဏ်ပြုသည့်နေ့ ဖြစ်သည်။';

  @override
  String get holidayNameAuthors => 'စာဆိုတော်နေ့';

  @override
  String get holidayAboutAuthors => 'မြန်မာ စာရေးဆရာ၊ စာဆိုတော်များကို ဂုဏ်ပြုသည့်နေ့ ဖြစ်ပြီး စာပေဟောပြောပွဲ၊ စာအုပ်ပြပွဲများ ကျင်းပကြသည်။';

  @override
  String get holidayNameAungSanBirthday => 'ဗိုလ်ချုပ်အောင်ဆန်း မွေးနေ့';

  @override
  String get holidayAboutAungSanBirthday => 'မြန်မာ့လွတ်လပ်ရေး ဖခင် ဗိုလ်ချုပ်အောင်ဆန်း ၁၉၁၅ ခုနှစ် ဖေဖော်ဝါရီ ၁၃ ရက်တွင် မွေးဖွားခဲ့သည်။ ကလေးများနေ့ အဖြစ်လည်း ကျင်းပသည်။';

  @override
  String get holidayNameValentines => 'ချစ်သူများနေ့';

  @override
  String get holidayAboutValentines => 'ဖေဖော်ဝါရီ ၁၄ ရက်နေ့တွင် ကျရောက်သော ချစ်သူများနေ့ ဖြစ်သည်။';

  @override
  String get holidayNameAprilFools => 'ဧပြီအရူးနေ့';

  @override
  String get holidayAboutAprilFools => 'ဧပြီ ၁ ရက်နေ့တွင် ကျရောက်ပြီး ပျော်စရာ နောက်ပြောင်ကြသည့်နေ့ ဖြစ်သည်။';

  @override
  String get holidayNameEarth => 'ကမ္ဘာမြေနေ့';

  @override
  String get holidayAboutEarth => 'ဧပြီ ၂၂ ရက်နေ့တွင် ကမ္ဘာတစ်ဝန်း သဘာဝပတ်ဝန်းကျင် ထိန်းသိမ်းရေးကို အားပေးသည့်နေ့ ဖြစ်သည်။';

  @override
  String get holidayNameRedCross => 'ကြက်ခြေနီနေ့';

  @override
  String get holidayAboutRedCross => 'ကြက်ခြေနီ တည်ထောင်သူ ဟင်နရီ ဒူနန့် မွေးနေ့ ဖြစ်သော မေလ ၈ ရက်တွင် ကျရောက်သည့် ကမ္ဘာ့ကြက်ခြေနီနေ့ ဖြစ်သည်။';

  @override
  String get holidayNameUnitedNations => 'ကုလသမဂ္ဂနေ့';

  @override
  String get holidayAboutUnitedNations => '၁၉၄၅ ခုနှစ် အောက်တိုဘာ ၂၄ ရက်တွင် ကုလသမဂ္ဂ ဖွဲ့စည်းတည်ထောင်ခြင်းကို အထိမ်းအမှတ်ပြုသည်။';

  @override
  String get holidayNameWorldTeachers => 'ကမ္ဘာ့ဆရာများနေ့';

  @override
  String get holidayAboutWorldTeachers => 'အောက်တိုဘာ ၅ ရက်နေ့တွင် ကျရောက်သော ယူနက်စကို၏ ကမ္ဘာ့ဆရာများနေ့ ဖြစ်သည်။';

  @override
  String get holidayNameHalloween => 'ဟယ်လိုဝင်း';

  @override
  String get holidayAboutHalloween => 'အောက်တိုဘာ ၃၁ ရက်နေ့ ညတွင် ဝတ်စုံများ ဝတ်ဆင်ကာ ပျော်ရွှင်ကြသည့်နေ့ ဖြစ်သည်။';

  @override
  String get holidaysSearchHint => 'ပိတ်ရက်များ ရှာရန်';

  @override
  String get holidaysFilterAll => 'အားလုံး';

  @override
  String get holidaysFilterPublic => 'ရုံးပိတ်ရက်';

  @override
  String get holidaysFilterReligious => 'ဘာသာရေး';

  @override
  String get holidaysFilterCultural => 'ယဉ်ကျေးမှု';

  @override
  String get holidaysFilterAnniversary => 'နှစ်ပတ်လည်နေ့များ';

  @override
  String get holidaysPublicHoliday => 'ရုံးပိတ်ရက်';

  @override
  String get holidaysObservance => 'အထိမ်းအမှတ်နေ့';

  @override
  String get holidaysKindNational => 'အမျိုးသား';

  @override
  String get holidaysKindReligious => 'ဘာသာရေး';

  @override
  String get holidaysKindCultural => 'ယဉ်ကျေးမှု';

  @override
  String get holidaysKindAnniversary => 'နှစ်ပတ်လည်နေ့';

  @override
  String get holidaysNextUp => 'နောက်ရုံးပိတ်ရက်';

  @override
  String holidaysDaysOff(int count) {
    return '$count ရက် ပိတ်သည်';
  }

  @override
  String holidaysDayCount(int count) {
    return '$count ရက်';
  }

  @override
  String holidaysDaysShort(String count) {
    return '$count ရက်';
  }

  @override
  String holidaysInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'နောက် $count ရက်',
      one: 'မနက်ဖြန်',
      zero: 'ယနေ့',
    );
    return '$_temp0';
  }

  @override
  String get holidaysNow => 'ယခု';

  @override
  String holidaysResults(int count, String year) {
    return '$year တွင် ပိတ်ရက် $count ခု';
  }

  @override
  String holidaysNoResults(String year, String query) {
    return '$year တွင် “$query” နှင့် ကိုက်ညီသည်များ မရှိပါ။';
  }

  @override
  String get holidaysSearchAllYears => 'နှစ်အားလုံးတွင် ရှာရန်';

  @override
  String holidaysYearsRange(String from, String to) {
    return '$from မှ $to အထိ';
  }

  @override
  String get holidaysEarlier => 'ယခုနှစ် အစောပိုင်း';

  @override
  String get holidaysComingUp => 'လာမည့်ရက်များ';

  @override
  String get holidaysNextYear => 'နောက်တစ်ကြိမ်';

  @override
  String get holidayGuideTitle => 'သိထားသင့်သည်များ';

  @override
  String get holidayGuideHappens => 'ဘာတွေ ကျင်းပကြသလဲ';

  @override
  String get holidayGuidePractical => 'လက်တွေ့ အကြံပြုချက်များ';

  @override
  String get holidayGuideEtiquette => 'လိုက်နာသင့်သော ဓလေ့များ';

  @override
  String get holidayGuideWhere => 'ဘယ်မှာ ကြည့်ရှုနိုင်သလဲ';

  @override
  String get holidaysOtherYears => 'အခြားနှစ်များ';

  @override
  String get holidaysOpenInCalendar => 'ပြက္ခဒိန်တွင် ဖွင့်ရန်';

  @override
  String holidaysNotThisYear(String year) {
    return '$year တွင် မရှိပါ';
  }

  @override
  String get holidaysViewsSubtitle => 'နှစ်တစ်နှစ်၏ ပိတ်ရက်အားလုံးနှင့် သတိပေးချက်များ';

  @override
  String holidaysViewsFooter(int count, String year) {
    return '$year တွင် ရုံးပိတ်ရက် $count ခု ရှိသည်။';
  }

  @override
  String get viewsCalendarGroup => 'ပြက္ခဒိန်';

  @override
  String get viewsExploreGroup => 'ရှာဖွေရန်';

  @override
  String get holidayRemindMe => 'သတိပေးရန်';

  @override
  String get holidayReminderEvening => 'အကြိုညနေ ၆ နာရီ';

  @override
  String get holidayReminderMorning => 'ထိုနေ့ နံနက် ၈ နာရီ';

  @override
  String get holidayReminderBoth => 'အကြိုညနေနှင့် ထိုနေ့ နံနက်';

  @override
  String get holidayRemindersTitle => 'သတိပေးချက်များ';

  @override
  String get holidayRemindersWhen => 'အချိန်';

  @override
  String get holidayRemindersEveningOption => 'အကြိုညနေ';

  @override
  String get holidayRemindersMorningOption => 'ထိုနေ့ နံနက်';

  @override
  String get holidayRemindersBothOption => 'နှစ်ခုလုံး';

  @override
  String get holidayRemindersFollow => 'လိုက်ကြည့်ရန်';

  @override
  String get holidayRemindersAllPublic => 'ရုံးပိတ်ရက်အားလုံး';

  @override
  String holidayRemindersAllPublicSubtitle(int count, String year) {
    return '$year တွင် $count ရက်';
  }

  @override
  String get holidayRemindersFooter => 'သတိပေးချက်များသည် နောက် ရက် ၆၀ အတွက် ဖြစ်ပြီး အက်ပ်ဖွင့်တိုင်း အသစ်ပြင်ဆင်သည်။';

  @override
  String get holidayRemindersIncluded => 'ရုံးပိတ်ရက်အားလုံးတွင် ပါဝင်သည်';

  @override
  String get holidayRemindersPermissionDenied => 'Myanmar Calendar အတွက် အသိပေးချက်များ ပိတ်ထားသည်။ သတိပေးချက်များ ရရှိရန် ဖုန်း၏ ဆက်တင်တွင် ဖွင့်ပါ။';

  @override
  String holidayReminderTomorrow(String holiday) {
    return 'မနက်ဖြန်: $holiday';
  }

  @override
  String holidayReminderToday(String holiday) {
    return 'ယနေ့: $holiday';
  }

  @override
  String get searchTitle => 'ရှာရန်';

  @override
  String get searchPlaceholder => 'ရက်စွဲ၊ ရုံးပိတ်ရက်၊ ပွဲ၊ မှတ်စု';

  @override
  String get searchHint => '“၁၃ ဧပြီ”၊ “တပေါင်းလပြည့်”၊ “တန်ခူးလဆန်း ၅”၊ “ဥပုသ်” သို့မဟုတ် ရုံးပိတ်ရက်၊ ပွဲ၊ မှတ်စု တစ်ခုခုကို ရှာကြည့်ပါ။';

  @override
  String get searchDate => 'ရက်စွဲ';

  @override
  String searchNoResults(String query) {
    return '“$query” နှင့် ကိုက်ညီသည့် အရာ မတွေ့ပါ။';
  }

  @override
  String get goodDaysTitle => 'ရက်ကောင်းများ';

  @override
  String get goodDaysViewsSubtitle => 'ဗေဒင်အရ ကောင်းသော ရက်များ';

  @override
  String goodDaysMonths(int count) {
    return '$count လ';
  }

  @override
  String get goodDaysNone => 'ဤကာလတွင် ရက်ကောင်း မရှိပါ။';

  @override
  String get goodDaysFooter => 'ရက်ကောင်းဆိုသည်မှာ ရက်ရာဇာ၊ အမြိတ္တစုတ် သို့မဟုတ် သမားဖြူ ကျပြီး ပြဿဒါး၊ သမားညို ကဲ့သို့ သတိထားရမည့်ရက် မကျသောနေ့ ဖြစ်သည်။ အရေးကြီးသော ရက်အတွက် ဗေဒင်ဆရာကိုလည်း မေးမြန်းပါ။';

  @override
  String get backupTitle => 'အရန်သိမ်းခြင်းနှင့် ပြန်ယူခြင်း';

  @override
  String get backupSubtitle => 'ပွဲများ၊ မှတ်စုများနှင့် သတိပေးချက်များကို ဖိုင်တစ်ခုတည်းဖြင့်';

  @override
  String get backupNow => 'ယခု အရန်သိမ်းရန်';

  @override
  String get backupRestore => 'အရန်ဖိုင်မှ ပြန်ယူရန်';

  @override
  String get backupFooter => 'ပွဲများ၊ အမျိုးအစားများ၊ မှတ်စုများ၊ ကုသိုလ်မှတ်တမ်း၊ လူများ၊ ကိုယ်ပိုင် ရုံးပိတ်ရက်များနှင့် ရုံးပိတ်ရက် သတိပေးချက် ရွေးချယ်မှုများကို ဖိုင်တစ်ခုတည်းတွင် သိမ်းသည်။ ဖုန်းအသစ်တွင် ပြန်ယူနိုင်ရန် Google Drive သို့မဟုတ် iCloud ကဲ့သို့ လုံခြုံသောနေရာတွင် သိမ်းထားပါ။ Calendar Studio ပရောဂျက်များကို သီးခြား ထုတ်ယူနိုင်သည်။';

  @override
  String get backupIcs => 'ပွဲများကို အခြားပြက္ခဒိန်များသို့ ထုတ်ရန်';

  @override
  String get backupIcsFooter => 'Google Calendar၊ Apple Calendar စသည်တို့နှင့် .ics ဖိုင်ဖြင့် ပွဲများ အပြန်အလှန် ရွှေ့နိုင်သည်။ သတိပေးချက်များနှင့် အမျိုးအစားများမှာ ဤအက်ပ်တွင်သာ ရှိမည်။';

  @override
  String get backupRestoreTitle => 'အရန်ဖိုင် ပြန်ယူရန်';

  @override
  String backupMadeOn(String date) {
    return '$date တွင် အရန်သိမ်းခဲ့သည်';
  }

  @override
  String get backupCustomHolidays => 'ကိုယ်ပိုင် ရုံးပိတ်ရက်များ';

  @override
  String get backupMerge => 'ရှိပြီးသားများထဲသို့ ပေါင်းထည့်ရန်';

  @override
  String get backupMergeSubtitle => 'ဤနေရာရှိ အားလုံးကို ထားပြီး ရှိပြီးသားများကို ကျော်မည်';

  @override
  String get backupReplace => 'အားလုံးကို အစားထိုးရန်';

  @override
  String get backupReplaceSubtitle => 'ဤနေရာရှိ ပွဲများနှင့် မှတ်စုများကို အရင်ဖျက်မည်';

  @override
  String get backupReplaceConfirm => 'ဤနေရာရှိ ပွဲများနှင့် မှတ်စုများကို ဖျက်ပြီး အရန်ဖိုင်မှ ပြန်ယူမလား?';

  @override
  String get backupRestored => 'အရန်ဖိုင်မှ ပြန်ယူပြီးပါပြီ';

  @override
  String get backupNotABackup => 'ဤဖိုင်သည် Myanmar Calendar အရန်ဖိုင် မဟုတ်ပါ။';

  @override
  String get backupNewer => 'ဤအရန်ဖိုင်သည် အက်ပ်ဗားရှင်းအသစ်မှ ဖြစ်သည်။ အက်ပ်ကို အပ်ဒိတ်လုပ်ပြီး ထပ်ကြိုးစားပါ။';

  @override
  String get backupFailed => 'တစ်ခုခု မှားယွင်းသွားသည်။ ထပ်ကြိုးစားပါ။';

  @override
  String get whatsNewNotesTitle_250 => 'နေ့စဉ် မှတ်စု';

  @override
  String get whatsNewNotesBody_250 => 'မည်သည့်နေ့တွင်မဆို မှတ်စု ရေးနိုင်ပါပြီ။ မှတ်စုရှိသော နေ့များကို အမှတ်အသားပြပြီး အမြင်များ › မှတ်စုများ တွင် အားလုံး ကြည့်နိုင်သည်။';

  @override
  String get whatsNewNotesAction_250 => 'မှတ်စုများ ဖွင့်ရန်';

  @override
  String get whatsNewSearchTitle_250 => 'အားလုံး ရှာဖွေရန်';

  @override
  String get whatsNewSearchBody_250 => 'ရက်စွဲများကို အင်္ဂလိပ် သို့မဟုတ် မြန်မာလို (၁၃ ဧပြီ၊ တပေါင်းလပြည့်၊ ဥပုသ်) ရှာနိုင်ပြီး ရုံးပိတ်ရက်၊ ပွဲနှင့် မှတ်စုများကိုလည်း ရှာနိုင်သည်။';

  @override
  String get whatsNewSearchAction_250 => 'ရှာကြည့်ရန်';

  @override
  String get whatsNewSabbathTitle_250 => 'ဥပုသ်နေ့ သတိပေးချက်';

  @override
  String get whatsNewSabbathBody_250 => 'ဥပုသ်နေ့တိုင်း၏ အကြိုညနေ သို့မဟုတ် ထိုနေ့နံနက်တွင် သတိပေးချက် ရယူနိုင်သည်။ ရုံးပိတ်ရက်များ › သတိပေးချက်များ တွင် ဖွင့်ပါ။';

  @override
  String get whatsNewSabbathAction_250 => 'သတိပေးချက် ဖွင့်ရန်';

  @override
  String get whatsNewGoodDaysTitle_250 => 'ရက်ကောင်းများ';

  @override
  String get whatsNewGoodDaysBody_250 => 'နောက်လများအတွင်း ဗေဒင်အရ ကောင်းသော ရက်များကို နေ့အလိုက်ပါ ရှာနိုင်သည်။';

  @override
  String get whatsNewGoodDaysAction_250 => 'ရက်ကောင်း ကြည့်ရန်';

  @override
  String get whatsNewBirthTitle_250 => 'မွေးနေ့';

  @override
  String get whatsNewBirthBody_250 => 'ပြောင်းလဲခြင်း › မွေးနေ့ တွင် မွေးနေ့ နံ၊ မဟာဘုတ်၊ အသက်အတိအကျနှင့် နောက် မြန်မာ မွေးနေ့ကို ကြည့်နိုင်သည်။';

  @override
  String get whatsNewBirthAction_250 => 'ပြောင်းလဲခြင်း ဖွင့်ရန်';

  @override
  String get whatsNewBackupTitle_250 => 'အရန်သိမ်းခြင်းနှင့် ပြန်ယူခြင်း';

  @override
  String get whatsNewBackupBody_250 => 'ပွဲများနှင့် မှတ်စုများကို ဖိုင်တစ်ခုတည်းတွင် သိမ်းပြီး ဖုန်းအသစ်တွင် ပြန်ယူနိုင်သည်။ Google သို့မဟုတ် Apple Calendar သို့လည်း ထုတ်နိုင်သည်။';

  @override
  String get whatsNewBackupAction_250 => 'ယခု အရန်သိမ်းရန်';

  @override
  String get dailySummary => 'နေ့စဉ် အကျဉ်းချုပ်';

  @override
  String get dailySummarySubtitle => 'နံနက်တိုင်း မြန်မာ ရက်စွဲ၊ ရုံးပိတ်ရက်၊ ဥပုသ်နှင့် ထိုနေ့၏ နက္ခတ်များ';

  @override
  String get dailySummaryTime => 'အချိန်';

  @override
  String get dailySummaryFooter => 'ရက် ၁၀ ရက်စာ ကြိုတင်သတ်မှတ်ပြီး အက်ပ်ဖွင့်တိုင်း အသစ်ပြင်ဆင်သည်။';

  @override
  String dailySummaryGood(String marks) {
    return 'ကောင်း: $marks';
  }

  @override
  String dailySummaryCaution(String marks) {
    return 'သတိ: $marks';
  }

  @override
  String get dailySummaryPlain => 'ယနေ့ ရုံးပိတ်ရက် သို့မဟုတ် ထူးခြားသည့် နက္ခတ် မရှိပါ။';

  @override
  String get repeatMyanmarYearly => 'နှစ်စဉ် မြန်မာ ရက်စွဲအတိုင်း';

  @override
  String get repeatMyanmarMonthly => 'လစဉ် မြန်မာ ရက်အတိုင်း';

  @override
  String repeatMyanmarEvery(String day) {
    return '$day တိုင်း';
  }

  @override
  String get eventsRepeatsMyanmarYearly => 'နှစ်စဉ် မြန်မာ ရက်စွဲအတိုင်း ထပ်ခါ';

  @override
  String get eventsRepeatsMyanmarMonthly => 'လစဉ် မြန်မာ ရက်အတိုင်း ထပ်ခါ';

  @override
  String get shareDayTitle => 'ဤနေ့ကို မျှဝေရန်';

  @override
  String get shareDaySquare => 'လေးထောင့်';

  @override
  String get shareDayStory => 'Story';

  @override
  String get shareDayImage => 'ပုံအဖြစ် မျှဝေရန်';

  @override
  String get shareDayText => 'စာသားအဖြစ် မျှဝေရန်';

  @override
  String get shareCardFooter => 'မြန်မာ ပြက္ခဒိန်';

  @override
  String get icsImport => 'အခြားပြက္ခဒိန်များမှ ထည့်ရန်';

  @override
  String icsImportQuestion(int count) {
    return 'ပွဲ $count ခု ထည့်မလား?';
  }

  @override
  String get icsImportConfirm => 'ထည့်ရန်';

  @override
  String icsSimplified(int count) {
    return 'ပွဲ $count ခုမှာ ဤအက်ပ်တွင် မရှိသော ထပ်ခါပုံစံ ဖြစ်၍ တစ်ကြိမ်တည်းအဖြစ် ထည့်မည်။';
  }

  @override
  String icsSkipped(int count) {
    return 'ပယ်ဖျက်ထားသော သို့မဟုတ် ပြောင်းထားသော $count ခုကို ချန်ထားမည်။';
  }

  @override
  String icsImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ပွဲ $count ခု ထည့်ပြီးပါပြီ',
      zero: 'အသစ် မရှိပါ - ထိုပွဲများ ရှိပြီးသား ဖြစ်သည်',
    );
    return '$_temp0';
  }

  @override
  String get icsNotACalendar => 'ဤဖိုင်သည် ပြက္ခဒိန် (.ics) ဖိုင် မဟုတ်ပါ။';

  @override
  String get icsNoEvents => 'ဤဖိုင်တွင် ပွဲ မရှိပါ။';

  @override
  String get widgetKindNote => 'ယနေ့ မှတ်စု';

  @override
  String get widgetKindGoodDays => 'ရက်ကောင်းများ';

  @override
  String get easyReading => 'စာလုံးကြီး';

  @override
  String get easyReadingDescription => 'ဖုန်း၏ စာလုံးအရွယ်အပြင် အက်ပ်တစ်ခုလုံးတွင် စာလုံးကို ပိုကြီးစွာ ပြမည်။';

  @override
  String get whatsNewDailyTitle_260 => 'နေ့စဉ် အကျဉ်းချုပ်';

  @override
  String get whatsNewDailyBody_260 => 'နံနက်တိုင်း မြန်မာ ရက်စွဲ၊ ရုံးပိတ်ရက်၊ ဥပုသ်နှင့် ထိုနေ့၏ နက္ခတ်များကို အသိပေးမည်။ ရုံးပိတ်ရက်များ › သတိပေးချက်များ တွင် ဖွင့်ပါ။';

  @override
  String get whatsNewDailyAction_260 => 'ဖွင့်ရန်';

  @override
  String get whatsNewMyanmarRepeatTitle_260 => 'မြန်မာ ရက်စွဲအတိုင်း ထပ်ခါ';

  @override
  String get whatsNewMyanmarRepeatBody_260 => 'မွေးနေ့၊ နှစ်ပတ်လည်နှင့် ဗုဒ္ဓဘာသာ နေ့ထူးများကို မြန်မာ ရက်စွဲအတိုင်း နှစ်စဉ် သို့မဟုတ် လစဉ် (ဥပမာ တပေါင်းလပြည့်တိုင်း) ထပ်ခါ သတ်မှတ်နိုင်ပါပြီ။';

  @override
  String get whatsNewMyanmarRepeatAction_260 => 'ပွဲအသစ်';

  @override
  String get whatsNewShareDayTitle_260 => 'နေ့ကို ပုံအဖြစ် မျှဝေရန်';

  @override
  String get whatsNewShareDayBody_260 => 'မည်သည့်နေ့ကိုမဆို Facebook၊ Viber အတွက် ပုံအဖြစ် (လေးထောင့် သို့မဟုတ် Story) မျှဝေနိုင်သည်။';

  @override
  String get whatsNewShareDayAction_260 => 'ပင်မ ဖွင့်ရန်';

  @override
  String get whatsNewTypedDatesTitle_260 => 'ရက်စွဲ ရိုက်ထည့်ရန်';

  @override
  String get whatsNewTypedDatesBody_260 => 'ရက်စွဲ ရွေးသည့်နေရာတိုင်းတွင် အင်္ဂလိပ် သို့မဟုတ် မြန်မာလို ရက်စွဲ ရိုက်ထည့်နိုင်ပါပြီ (၁၃ ဧပြီ ၂၀၂၇၊ တပေါင်းလပြည့် ၁၃၈၈)။';

  @override
  String get whatsNewWidgetsTitle_260 => 'widget အသစ် နှစ်ခု';

  @override
  String get whatsNewWidgetsBody_260 => 'ယနေ့ မှတ်စုနှင့် ရက်ကောင်းများ ကို ပင်မမျက်နှာပြင်တွင် ထားနိုင်ပါပြီ။';

  @override
  String get whatsNewWidgetsAction_260 => 'Widget ဆက်တင်';

  @override
  String get whatsNewIcsImportTitle_260 => 'အခြားပြက္ခဒိန်များမှ ထည့်ရန်';

  @override
  String get whatsNewIcsImportBody_260 => 'Google သို့မဟုတ် Apple Calendar မှ ပွဲများကို .ics ဖိုင်ဖြင့် ထည့်နိုင်ပါပြီ။';

  @override
  String get whatsNewIcsImportAction_260 => 'ထည့်ရန်';

  @override
  String get whatsNewEasyReadingTitle_260 => 'စာလုံးကြီး';

  @override
  String get whatsNewEasyReadingBody_260 => 'စာလုံး သေးသည်ဟု ထင်သူများအတွက် အက်ပ်တစ်ခုလုံးတွင် စာလုံးကို ပိုကြီးစွာ ပြနိုင်ပါပြီ။';

  @override
  String get whatsNewEasyReadingAction_260 => 'ဖွင့်ရန်';

  @override
  String get longWeekendsTitle => 'ရုံးပိတ်ရက်ရှည်များ';

  @override
  String longWeekendsTake(String days) {
    return '$days ခွင့်ယူပါ';
  }

  @override
  String get longWeekendsNoLeave => 'ခွင့်ယူစရာ မလို';

  @override
  String longWeekendsDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'ပိတ်ရက် $countString ရက်';
  }

  @override
  String longWeekendsLeaveDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ခွင့် $countString ရက်အထိ',
      one: 'ခွင့် ၁ ရက်',
    );
    return '$_temp0';
  }

  @override
  String get longWeekendsNone => 'ယခုနှစ်တွင် ရုံးပိတ်ရက်ရှည် မကျန်တော့ပါ။';

  @override
  String get longWeekendsFooter => 'စနေ၊ တနင်္ဂနွေနှင့် ရုံးပိတ်ရက်များကို ပိတ်ရက်အဖြစ် တွက်သည်။ မိမိ အလုပ်ဌာန၏ ပိတ်ရက်ကိုလည်း စစ်ဆေးပါ။';

  @override
  String get meritTitle => 'ကုသိုလ်';

  @override
  String get meritDiaryTitle => 'ကုသိုလ်မှတ်တမ်း';

  @override
  String get meritViewsSubtitle => 'ဒါန၊ သီလ၊ ဘာဝနာ';

  @override
  String get meritAdd => 'ကုသိုလ် မှတ်ရန်';

  @override
  String get meritKindDonation => 'ဒါန';

  @override
  String get meritKindPrecepts => 'သီလ';

  @override
  String get meritKindMeditation => 'ဘာဝနာ';

  @override
  String get meritKindOther => 'အခြား';

  @override
  String get meritNoteHint => 'ဘာလုပ်ခဲ့သလဲ (မထည့်လည်းရ)';

  @override
  String get meritAmountKyats => 'ကျပ် (မထည့်လည်းရ)';

  @override
  String get meritAmountMinutes => 'မိနစ် (မထည့်လည်းရ)';

  @override
  String meritKyats(int amount) {
    final intl.NumberFormat amountNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$amountString ကျပ်';
  }

  @override
  String meritMinutes(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString မိနစ်';
  }

  @override
  String meritStreak(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ဥပုသ် $countString ကြိမ် ဆက်တိုက်',
      zero: 'ဥပုသ် ဆက်တိုက် မရှိသေးပါ',
    );
    return '$_temp0';
  }

  @override
  String get meritStreakFooter => 'သီလ ဆောက်တည်ခြင်း သို့မဟုတ် ဘာဝနာ ပွားများခြင်း မှတ်ထားသော ဥပုသ်နေ့ ဆက်တိုက် အရေအတွက်။';

  @override
  String get meritThisYear => 'ယခုနှစ်';

  @override
  String get meritEmpty => 'မှတ်တမ်း မရှိသေးပါ။ မည်သည့်နေ့တွင်မဆို ကုသိုလ် မှတ်နိုင်သည်။';

  @override
  String get whatsNewLongWeekendsTitle_270 => 'ရုံးပိတ်ရက်ရှည်များ';

  @override
  String get whatsNewLongWeekendsBody_270 => 'ယခုနှစ်၏ ရုံးပိတ်ရက်ရှည်များနှင့် ခွင့်ဘယ်နှရက်ယူလျှင် ပိုရှည်မည်ကို ကြည့်နိုင်ပါပြီ။ ခွင့် ၁ ရက်ယူ၍ ၅ ရက် နားနိုင်သည်။';

  @override
  String get whatsNewLongWeekendsAction_270 => 'ကြည့်ရန်';

  @override
  String get whatsNewMeritTitle_270 => 'ကုသိုလ်မှတ်တမ်း';

  @override
  String get whatsNewMeritBody_270 => 'ဒါန၊ သီလ၊ ဘာဝနာကို မည်သည့်နေ့တွင်မဆို မှတ်ထားပြီး ဥပုသ် ဆက်တိုက် စောင့်နိုင်ပါပြီ။';

  @override
  String get whatsNewMeritAction_270 => 'မှတ်တမ်း ဖွင့်ရန်';

  @override
  String get whatsNewShareEventsTitle_270 => 'ပွဲစဉ် မျှဝေရန်';

  @override
  String get whatsNewShareEventsBody_270 => 'ပွဲစဉ်ကို QR ကုဒ်၊ လင့်ခ် သို့မဟုတ် .ics ဖိုင်ဖြင့် မျှဝေနိုင်ပါပြီ။ မြန်မာ ရက်စွဲအတိုင်း ထပ်ခါခြင်းလည်း ပါသည်။';

  @override
  String get whatsNewShareEventsAction_270 => 'ပွဲစဉ်များ';

  @override
  String get whatsNewWidgetTicksTitle_270 => 'widget မှ ပြီးကြောင်း မှတ်ရန်';

  @override
  String get whatsNewWidgetTicksBody_270 => 'Agenda နှင့် ယနေ့ widget တွင် စက်ဝိုင်းကို နှိပ်၍ ပွဲစဉ် ပြီးကြောင်း မှတ်နိုင်ပါပြီ။ ယနေ့ မှတ်စု widget မှ မှတ်စုကို တန်းရေးနိုင်သည်။';

  @override
  String get whatsNewWidgetTicksAction_270 => 'Widget ဆက်တင်';

  @override
  String get whatsNewWatchTitle_270 => 'နာရီပေါ်တွင်';

  @override
  String get whatsNewWatchBody_270 => 'Apple Watch နှင့် Wear OS ပေါ်တွင် မြန်မာ ရက်စွဲ၊ ရုံးပိတ်ရက်နှင့် လအခြေအနေကို နာရီမျက်နှာပြင် complication များဖြင့် ကြည့်နိုင်ပါပြီ။';

  @override
  String get whatsNewLentTitle_280 => 'ဝါတွင်း';

  @override
  String get whatsNewLentBody_280 => 'ဝါတွင်း ဘယ်နှရက်မြောက်၊ ကျန်သော ဥပုသ်နေ့များနှင့် ရှေ့တွင်ရှိသော အထူးနေ့များကို ပင်မစာမျက်နှာနှင့် Views › ဝါတွင်း တွင် ကြည့်နိုင်ပါပြီ။';

  @override
  String get whatsNewLentAction_280 => 'ဝါတွင်း ဖွင့်ရန်';

  @override
  String get whatsNewSkyTimesTitle_280 => 'နေနှင့် လ အချိန်';

  @override
  String get whatsNewSkyTimesBody_280 => 'မြို့ကို ရွေးပြီး နေထွက်၊ နေဝင်၊ လထွက်၊ လဝင် အချိန်များနှင့် ဥပုသ်နေ့ အရုဏ်တက်ချိန်ကို နေ့အသေးစိတ်တွင် ကြည့်နိုင်ပါပြီ။ တည်နေရာ ခွင့်ပြုချက် မလိုပါ။';

  @override
  String get whatsNewSkyTimesAction_280 => 'မြို့ ရွေးရန်';

  @override
  String get whatsNewPeopleTitle_280 => 'လူများနှင့် မွေးနေ့များ';

  @override
  String get whatsNewPeopleBody_280 => 'မိသားစုနှင့် မိတ်ဆွေများ၏ မွေးနေ့ကို မှတ်ထားပြီး အသက်၊ မွေးနေ့ နံနှင့် အင်္ဂလိပ်၊ မြန်မာ မွေးနေ့ သတိပေးချက်များ ရနိုင်ပါပြီ။';

  @override
  String get whatsNewPeopleAction_280 => 'လူ ထည့်ရန်';

  @override
  String get whatsNewAutoBackupTitle_280 => 'အလိုအလျောက် အရန်သိမ်းခြင်း';

  @override
  String get whatsNewAutoBackupBody_280 => 'ဖုန်း၊ Google Drive သို့မဟုတ် iCloud Drive ရှိ ဖိုင်တွဲတစ်ခုကို တစ်ကြိမ် ရွေးထားလျှင် အပတ်စဉ် သို့မဟုတ် လစဉ် အရန်ဖိုင် သိမ်းပေးပါမည်။';

  @override
  String get whatsNewAutoBackupAction_280 => 'ဖွင့်ရန်';

  @override
  String get whatsNewNewIconsTitle_280 => 'ပုံစံသစ်';

  @override
  String get whatsNewNewIconsBody_280 => 'အက်ပ်တစ်ခုလုံးတွင် ပိုရှင်းလင်းသော အိုင်ကွန်အသစ်များနှင့် ရောက်နေသော tab ကို ပိုထင်ရှားစွာ ပြပါပြီ။';

  @override
  String get whatsNewYearPlannerTitle_290 => 'တစ်နှစ်စာ ပြက္ခဒိန် ပုံနှိပ်ခြင်း';

  @override
  String get whatsNewYearPlannerBody_290 => 'လ ၁၂ လလုံး၊ လပြည့်၊ လကွယ်၊ ရုံးပိတ်ရက်နှင့် ဥပုသ်နေ့များ ပါသော စာမျက်နှာတစ်ခုကို Views › နှစ်မြင်ကွင်း မှ ပုံနှိပ်နိုင် သို့မဟုတ် သိမ်းနိုင်ပါပြီ။';

  @override
  String get whatsNewYearPlannerAction_290 => 'နှစ်မြင်ကွင်း ဖွင့်ရန်';

  @override
  String get whatsNewSabbathPracticeTitle_290 => 'ဥပုသ်ကျင့်စဉ်';

  @override
  String get whatsNewSabbathPracticeBody_290 => 'ငါးပါးသီလ သို့မဟုတ် ရှစ်ပါးသီလကို စာရင်းဖြင့် စောင့်ထိန်းပြီး ခေါင်းလောင်းပါသော အချိန်မှတ်ဖြင့် တရားထိုင်နိုင်ပါပြီ။ နှစ်ခုလုံး ကုသိုလ်မှတ်တမ်းတွင် ပါဝင်ပါသည်။';

  @override
  String get whatsNewSabbathPracticeAction_290 => 'စတင်ရန်';

  @override
  String get whatsNewCountdownsTitle_290 => 'ရက်ရေတွက်ခြင်း';

  @override
  String get whatsNewCountdownsBody_290 => 'ရုံးပိတ်ရက်၊ ပွဲ သို့မဟုတ် မွေးနေ့ကို ပင်ထိုးပြီး ပင်မစာမျက်နှာနှင့် Countdown widget တွင် ကျန်ရက်များကို ကြည့်နိုင်ပါပြီ။';

  @override
  String get whatsNewCountdownsAction_290 => 'ကြည့်ရန်';

  @override
  String get whatsNewWatchesTitle_290 => 'နာရီတွင် ပိုမိုပြည့်စုံ';

  @override
  String get whatsNewWatchesBody_290 => 'Apple Watch နှင့် Wear OS တွင် ဝါတွင်းရက်၊ နေထွက်ချိန်နှင့် မွေးနေ့များကို ပြပါပြီ။ Wear OS သည် မွေးနေ့များနှင့် မြို့ကို ဖုန်းမှ ရယူပါသည်။';

  @override
  String get whatsNewDesktopTitle_290 => 'Mac နှင့် PC တွင်လည်း';

  @override
  String get whatsNewDesktopBody_290 => 'မြန်မာပြက္ခဒိန်ကို macOS နှင့် Windows တွင် သုံးနိုင်ပါပြီ။ GitHub ရှိ releases စာမျက်နှာမှ ဒေါင်းလုဒ်လုပ်ပါ။';

  @override
  String get notesTitle => 'မှတ်စုများ';

  @override
  String get notesViewsSubtitle => 'နေ့အလိုက် ရေးထားသော မှတ်စုများ';

  @override
  String get noteTitle => 'မှတ်စု';

  @override
  String get noteAdd => 'မှတ်စု ထည့်ရန်';

  @override
  String get noteHint => 'ဒီနေ့အတွက် မှတ်ထားချင်တာ ရေးပါ';

  @override
  String get noteDelete => 'မှတ်စု ဖျက်ရန်';

  @override
  String get noteDeleteQuestion => 'ဤမှတ်စုကို ဖျက်မလား?';

  @override
  String get notesEmpty => 'မှတ်စု မရှိသေးပါ။ မည်သည့်နေ့ကိုမဆို ဖွင့်ပြီး “မှတ်စု ထည့်ရန်” ကို နှိပ်ပါ။';

  @override
  String get notesSearch => 'မှတ်စု ရှာရန်';

  @override
  String get notesNoMatches => 'ရှာသည့်စာနှင့် ကိုက်ညီသော မှတ်စု မရှိပါ။';

  @override
  String get sabbathReminderName => 'ဥပုသ်နေ့';

  @override
  String get holidayRemindersSabbath => 'ဥပုသ်နေ့များ';

  @override
  String get holidayRemindersSabbathSubtitle => 'လပြည့်၊ လကွယ်နှင့် လဆန်း၊ လဆုတ် ၈ ရက်နေ့များ';

  @override
  String get sabbathRemindMe => 'ဥပုသ်နေ့တိုင်း သတိပေးရန်';

  @override
  String holidayReminderBodyPublic(String dates) {
    return 'ရုံးပိတ်ရက် · $dates';
  }

  @override
  String get whatsNewTitle => 'အသစ်များ';

  @override
  String whatsNewBadge(String version) {
    return '$version တွင် အသစ်';
  }

  @override
  String whatsNewFromVersion(String version) {
    return '$version မှ';
  }

  @override
  String whatsNewPageOf(int page, int count) {
    return '$count ခုအနက် $page';
  }

  @override
  String get whatsNewNext => 'နောက်တစ်ခု';

  @override
  String get whatsNewDone => 'ပြီးပါပြီ';

  @override
  String get whatsNewSeeAll => 'အပ်ဒိတ်အားလုံး ကြည့်ရန်';

  @override
  String whatsNewThisUpdate(String version) {
    return 'ဗားရှင်း $version · ယခုအပ်ဒိတ်';
  }

  @override
  String whatsNewVersion(String version) {
    return 'ဗားရှင်း $version';
  }

  @override
  String get whatsNewHolidaysTitle => 'ရုံးပိတ်ရက်များ';

  @override
  String get whatsNewHolidaysBody => 'နှစ်တစ်နှစ်၏ ပိတ်ရက်အားလုံးကို တစ်နေရာတည်းတွင် ကြည့်နိုင်သည်။ မြန်မာ သို့မဟုတ် အင်္ဂလိပ်လို ရှာနိုင်ပြီး နေ့တစ်နေ့ချင်း၏ အဓိပ္ပာယ်ကို ဖတ်ကာ အကြိုညနေတွင် သတိပေးချက် ရယူနိုင်သည်။';

  @override
  String get whatsNewHolidaysAction => 'ပိတ်ရက်များ ကြည့်ရန်';

  @override
  String get whatsNewWidgetsTitle => 'ပင်မစာမျက်နှာ ဝစ်ဂျက်အသစ်များ';

  @override
  String get whatsNewWidgetsBody => 'ယနေ့ရက်စွဲမှ သင်္ကြန်အထိ ရက်ရေတွက်ခြင်းအထိ ဝစ်ဂျက် ကိုးမျိုး၊ ပုံစံ ငါးမျိုး။ မည်သည့်နေ့ကိုမဆို နှိပ်၍ အက်ပ်တွင် ဖွင့်နိုင်သည်။';

  @override
  String get whatsNewWidgetsAction => 'ဝစ်ဂျက် ဆက်တင်';

  @override
  String get whatsNewThemesTitle => 'ပြက္ခဒိန် အပြင်အဆင်နှင့် ပုံစံများ';

  @override
  String get whatsNewThemesBody => 'ပင်မပြက္ခဒိန်အတွက် အပြင်အဆင် ၂၂ မျိုး (ပြက္ခဒိန်စုံ ကို မူလအဖြစ်) နှင့် စေတီမှ ကြယ်စုံညအထိ ပုံစံ ဆယ့်နှစ်မျိုး။';

  @override
  String get whatsNewThemesAction => 'ပုံစံ ရွေးရန်';

  @override
  String get whatsNewColorsTitle => 'စိတ်ကြိုက် အရောင်များ';

  @override
  String get whatsNewColorsBody => 'အက်ပ်တစ်ခုလုံးအတွက် အဓိကအရောင် တစ်ခု ရွေးနိုင်သည် သို့မဟုတ် အဆင့်မြင့်တွင် အရောင်တိုင်းကို ချိန်ညှိနိုင်သည်။';

  @override
  String get whatsNewColorsAction => 'အရောင် ရွေးရန်';

  @override
  String get whatsNewIconsTitle => 'အက်ပ် အိုင်ကွန်များ';

  @override
  String get whatsNewIconsBody => 'လ၊ သစ်တော၊ ရိုးရာ အပါအဝင် အက်ပ်အိုင်ကွန် ခြောက်မျိုးမှ ရွေးနိုင်သည်။';

  @override
  String get whatsNewIconsAction => 'အိုင်ကွန် ပြောင်းရန်';

  @override
  String get whatsNewNewIconsBody => 'လ စာမျက်နှာ အိုင်ကွန်အသစ်နှင့် အရုဏ်၊ သင်္ကြန်၊ စေတီ အပါအဝင် ဒီဇိုင်း ဆယ်မျိုးမှ ရွေးနိုင်သည်။';

  @override
  String get whatsNewNewIconsTitle => 'အက်ပ်အိုင်ကွန် အသစ်';

  @override
  String get whatsNewTimetablesAction => 'ပွဲ ထည့်ရန်';

  @override
  String get whatsNewTimetablesBody => 'ရွေးထားသော နေ့များတွင် နေ့တစ်နေ့စီ၏ အချိန်ဖြင့် ထပ်ခါသတ်မှတ်နိုင်သည်၊ သို့မဟုတ် မည်သည့်ရက်များကိုမဆို ပွဲတစ်ခုတည်းအဖြစ် သိမ်းနိုင်သည်။';

  @override
  String get whatsNewTimetablesTitle => 'အတန်းချိန်ဇယားနှင့် ရက်များစွာ';

  @override
  String get whatsNewStudioTitle => 'Calendar Studio';

  @override
  String get whatsNewStudioBody => 'နံရံကပ်၊ စားပွဲတင်နှင့် ဆိုရှယ်မီဒီယာ ပြက္ခဒိန်များကို ပုံစံများမှ ဒီဇိုင်းဆွဲပြီး ပုံနှိပ်ရန် PDF နှင့် ပုံများအဖြစ် ထုတ်ယူနိုင်သည်။';

  @override
  String get whatsNewStudioAction => 'Studio ဖွင့်ရန်';

  @override
  String get whatsNewGuideTitle => 'ပွဲတော်များ ရှင်းလင်းချက်';

  @override
  String get whatsNewGuideBody => 'ပြက္ခဒိန်ပေါ်ရှိ ရုံးပိတ်ရက်ကို နှိပ်လျှင် ထိုနေ့၏ အဓိပ္ပာယ်ကို ဖတ်နိုင်သည်။ ရုံးပိတ်ရက် စာမျက်နှာတိုင်းတွင် ဘာတွေလုပ်ကြသလဲ၊ အသုံးဝင်သော အကြံပြုချက်များ၊ ယဉ်ကျေးမှုနှင့် ဘယ်မှာကြည့်ရမလဲ ပါသော \"သိထားသင့်သည်များ\" ပါဝင်လာပါပြီ။';

  @override
  String get whatsNewEnglishDatesTitle => 'အနောက်ရက်စွဲ အင်္ဂလိပ်လို';

  @override
  String get whatsNewEnglishDatesBody => 'ပြက္ခဒိန်ဘာသာစကား မည်သို့ပင်ဖြစ်စေ အနောက်လအမည်နှင့် ဂဏန်းများကို အက်ပ်နှင့် widget များတွင် အင်္ဂလိပ်လို (October 2026) ပြနိုင်ပါပြီ။';

  @override
  String get whatsNewEnglishDatesAction => 'ဖွင့်ရန်';

  @override
  String get onboardingSkip => 'ကျော်ရန်';

  @override
  String get onboardingContinue => 'ဆက်ရန်';

  @override
  String get onboardingSetUp => 'အက်ပ်ကို ပြင်ဆင်ရန်';

  @override
  String get onboardingNotNow => 'နောက်မှ';

  @override
  String get onboardingStart => 'စတင်ရန်';

  @override
  String onboardingStep(int step, int count) {
    return 'အဆင့် $count ခုအနက် $step';
  }

  @override
  String get onboardingWelcomeTitle => 'မြန်မာ ပြက္ခဒိန်မှ ကြိုဆိုပါသည်';

  @override
  String get onboardingWelcomeBody => 'မြန်မာ ရက်စွဲနှင့် အင်္ဂလိပ် ရက်စွဲကို နေ့စဉ် ယှဉ်ကြည့်နိုင်ပါသည်။';

  @override
  String get onboardingCalendarsTitle => 'ပြက္ခဒိန် နှစ်ခု တစ်နေရာတည်း';

  @override
  String get onboardingCalendarsBody => 'နေ့တိုင်းတွင် မြန်မာရက်စွဲ၊ လ၏ အနေအထားနှင့် ဥပုသ်နေ့ကို ပြပြီး ဗေဒင် အချက်အလက်များကို တစ်ချက်နှိပ်ရုံဖြင့် ကြည့်နိုင်သည်။';

  @override
  String get onboardingHolidaysTitle => 'ပိတ်ရက် မလွတ်စေရ';

  @override
  String get onboardingHolidaysBody => 'ပိတ်ရက်အားလုံးကို ကြည့်ရှု ရှာဖွေနိုင်ပြီး ကိုယ်ပိုင် ပွဲစဉ်များ ထည့်ကာ အကြိုညနေတွင် သတိပေးချက် ရယူနိုင်သည်။';

  @override
  String get onboardingYoursTitle => 'ကိုယ်ပိုင်ပုံစံ ပြုလုပ်ပါ';

  @override
  String get onboardingYoursBody => 'အရောင်နှင့် ပြက္ခဒိန်ပုံစံများ ရွေးချယ်ပြီး ပင်မစာမျက်နှာ ဝစ်ဂျက်များ ထည့်ကာ Calendar Studio တွင် ပုံနှိပ်ရန် ပြက္ခဒိန်များ ဒီဇိုင်းဆွဲနိုင်သည်။';

  @override
  String get onboardingLanguagesTitle => 'ဘာသာစကား ရွေးချယ်ပါ';

  @override
  String get onboardingAppLanguage => 'အက်ပ် ဘာသာစကား';

  @override
  String get onboardingCalendarLanguageFooter => 'လအမည်များ၊ ပိတ်ရက်များနှင့် လ၏ အနေအထားများသည် ပြက္ခဒိန် ဘာသာစကားကို သုံးသည်။';

  @override
  String get onboardingLookTitle => 'အသွင်အပြင် ရွေးပါ';

  @override
  String get onboardingThemeAutomatic => 'အလိုအလျောက်';

  @override
  String get onboardingThemeLight => 'အလင်း';

  @override
  String get onboardingThemeDark => 'အမှောင်';

  @override
  String get onboardingColour => 'အရောင်';

  @override
  String get onboardingColourFooter => 'အရောင်နှင့် ပြက္ခဒိန်ပုံစံ ပိုမိုသည် ဆက်တင် › အသွင်အပြင် တွင် ရှိသည်။';

  @override
  String get onboardingPrivacyTitle => 'သင့်ပြက္ခဒိန်သည် သင့်ဖုန်းထဲတွင်သာ ရှိသည်';

  @override
  String get onboardingPrivacyBody => 'ပွဲစဉ်များနှင့် မှတ်စုများသည် သင့်ဖုန်းမှ ဘယ်တော့မှ ထွက်မသွားပါ။ အမည်မဖော်သော အချက်အလက်များ မျှဝေ၍ အက်ပ်ကို တိုးတက်အောင် ကူညီနိုင်သည်။';

  @override
  String get onboardingUsageStats => 'အသုံးပြုမှု စာရင်း';

  @override
  String get onboardingUsageStatsSubtitle => 'မည်သည့်စာမျက်နှာ သုံးသည်ကိုသာ၊ ပါဝင်သည့် အကြောင်းအရာ မဟုတ်ပါ';

  @override
  String get onboardingCrashReports => 'ပျက်ယွင်းမှု အစီရင်ခံစာ';

  @override
  String get onboardingCrashReportsSubtitle => 'အက်ပ် ပျက်သွားမှသာ ပို့သည်';

  @override
  String get onboardingPrivacyFooter => 'ဆက်တင်များ › ကိုယ်ရေးကိုယ်တာ နှင့် ဒေတာ တွင် အချိန်မရွေး ပြောင်းနိုင်သည်။';

  @override
  String get onboardingNotificationsTitle => 'လိုအပ်ချိန်တွင် သတိပေးချက်';

  @override
  String get onboardingEventReminders => 'ပွဲစဉ် သတိပေးချက်';

  @override
  String get onboardingEventRemindersSubtitle => 'ပွဲစဉ်တစ်ခုချင်းအတွက် သင်ရွေးသည့်အချိန်တွင်';

  @override
  String get onboardingHolidayReminders => 'ပိတ်ရက် သတိပေးချက်';

  @override
  String get onboardingHolidayRemindersSubtitle => 'သင်လိုက်ကြည့်သော ပိတ်ရက်များ၏ အကြိုညနေတွင်';

  @override
  String get onboardingAllowNotifications => 'အသိပေးချက်များ ခွင့်ပြုရန်';

  @override
  String get onboardingDoneTitle => 'အားလုံး အဆင်သင့်ပါ';

  @override
  String onboardingDoneToday(String date) {
    return 'ယနေ့သည် $date ဖြစ်သည်။';
  }

  @override
  String get onboardingWidgetTipTitle => 'အကြံပြုချက် - ဝစ်ဂျက် ထည့်ပါ';

  @override
  String get onboardingWidgetTipBody => 'မြန်မာရက်စွဲကို ပင်မစာမျက်နှာတွင် ကြည့်ပါ။ နေရာလွတ်ကို ဖိထားပြီး Myanmar Calendar ကို ထည့်ပါ။';

  @override
  String get viewsMyanmarMonth => 'မြန်မာလ';

  @override
  String get viewsMyanmarMonthSubtitle => 'လဆန်း၊ လဆုတ် အလိုက် မြန်မာလ';

  @override
  String get viewsAgenda => 'အစီအစဉ်';

  @override
  String get viewsAgendaSubtitle => 'ရှေ့လာမည့် ရုံးပိတ်ရက်၊ ဥပုသ်၊ လပြည့်လကွယ်နှင့် သင့်ပွဲများ';

  @override
  String get dayDetailsComingUp => 'လာမည့်ရက်များ';

  @override
  String get dayDetailsNagahleCompass => 'နဂါးခေါင်း';

  @override
  String get dayDetailsNoAstrologicalDays => 'ထူးခြားသော ဗေဒင်ရက် မရှိပါ';

  @override
  String get repeatOn => 'နေ့များ';

  @override
  String get repeatEveryWeek => 'အပတ်တိုင်း';

  @override
  String repeatEveryWeeks(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString ပတ်တစ်ကြိမ်';
  }

  @override
  String get repeatEnds => 'ပြီးဆုံးမည်';

  @override
  String get repeatEndsOnDate => 'ရက်စွဲတစ်ခုတွင်';

  @override
  String get repeatEndsAfter => 'အကြိမ်ရေပြည့်လျှင်';

  @override
  String repeatTimes(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString ကြိမ်';
  }

  @override
  String repeatUntil(String date) {
    return '$date အထိ';
  }

  @override
  String get repeatTimePerDay => 'နေ့အလိုက် အချိန်သတ်မှတ်';

  @override
  String get repeatTimePerDayNote => 'အချိန်မတူသော နေ့များကို အချိန်တစ်ခုစီအတွက် အပတ်စဉ်ပွဲတစ်ခုစီအဖြစ် သိမ်းမည်။';

  @override
  String repeatEventsCreated(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'ပွဲ $countString ခု ဖန်တီးပြီး';
  }

  @override
  String get repeatPerDay => 'နေ့အလိုက်';

  @override
  String get repeatSpecificDates => 'ရွေးထားသောရက်များ';

  @override
  String get repeatChooseDates => 'ရက်များ ရွေးမည်';

  @override
  String repeatDatesCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString ရက်';
  }

  @override
  String eventsRepeatsOnDates(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString ရက်တွင်';
  }

  @override
  String get eventsAddMoreDates => 'ရက်များ ထပ်ထည့်မည်';

  @override
  String get repeatDaily => 'နေ့စဉ်';

  @override
  String get repeatWeekly => 'အပတ်စဉ်';

  @override
  String get repeatMonthly => 'လစဉ်';

  @override
  String get repeatYearly => 'နှစ်စဉ်';

  @override
  String get appIconDawn => 'အရုဏ်';

  @override
  String get appIconThingyan => 'သင်္ကြန်';

  @override
  String get appIconPagoda => 'စေတီ';

  @override
  String get appIconClassic => 'မူလ';

  @override
  String get eventShareTitle => 'ပွဲစဉ် မျှဝေရန်';

  @override
  String get eventShareQrHint => 'ဖုန်းကင်မရာဖြင့် စကင်ဖတ်ပြီး ဤပွဲစဉ်ကို မြန်မာပြက္ခဒိန်ထဲ ထည့်နိုင်သည်။';

  @override
  String get eventShareQrNoNotes => 'QR ကုဒ်တွင် မှတ်ချက်များ မပါပါ။ လင့်ခ်နှင့် ဖိုင်တွင် ပါသည်။';

  @override
  String get eventShareTooLarge => 'ဤပွဲစဉ်သည် QR ကုဒ်အတွက် ရှည်လွန်းသည်။ လင့်ခ် သို့မဟုတ် ဖိုင်ဖြင့် မျှဝေပါ။';

  @override
  String get eventShareLink => 'လင့်ခ် မျှဝေရန်';

  @override
  String get eventShareCopyLink => 'လင့်ခ် ကူးယူရန်';

  @override
  String get eventShareLinkCopied => 'လင့်ခ် ကူးယူပြီး';

  @override
  String get eventShareFile => 'ပြက္ခဒိန်ဖိုင် (.ics) အဖြစ် မျှဝေရန်';

  @override
  String get eventShareFooter => 'လင့်ခ်ကို မြန်မာပြက္ခဒိန်တွင် ဖွင့်နိုင်သည်။ ဖိုင်ကို မည်သည့် ပြက္ခဒိန်အက်ပ်တွင်မဆို သုံးနိုင်သည်။ သတိပေးချက်များ မပါပါ။';

  @override
  String eventShareMessage(String title) {
    return '\"$title\" ကို မြန်မာပြက္ခဒိန်ထဲ ထည့်ရန်-';
  }

  @override
  String get sharedEventTitle => 'မျှဝေထားသော ပွဲစဉ်';

  @override
  String get sharedEventAdd => 'ကျွန်ုပ်၏ ပြက္ခဒိန်ထဲ ထည့်ရန်';

  @override
  String get sharedEventAdded => 'သင့်ပြက္ခဒိန်ထဲ ထည့်ပြီးပါပြီ';

  @override
  String get sharedEventFooter => 'တစ်စုံတစ်ယောက်က ဤပွဲစဉ်ကို သင့်ထံ မျှဝေထားသည်။ သတိပေးချက်များ မပါသဖြင့် ထည့်ပြီးနောက် ကိုယ်တိုင် သတ်မှတ်ပါ။';

  @override
  String get sharedEventInvalid => 'ဤပွဲစဉ်ကို ဖတ်၍ မရပါ';

  @override
  String get sharedEventInvalidMessage => 'လင့်ခ် ပြတ်တောက်နေခြင်း သို့မဟုတ် အက်ပ်ဗားရှင်းအသစ်မှ ဖြစ်နိုင်သည်။';

  @override
  String get sharedEventFailed => 'ပွဲစဉ်ကို ထည့်၍ မရပါ';

  @override
  String get watchPreviousDay => 'ယခင်နေ့';

  @override
  String get watchNextDay => 'နောက်နေ့';

  @override
  String get watchSwipeHint => 'အခြားနေ့များအတွက် ဘေးသို့ ပွတ်ဆွဲပါ';

  @override
  String get webStorageTemporary => 'ဤဘရောက်ဇာသည် သင့်ဒေတာကို မသိမ်းထားပါ။ ဤတက်ဘ်ကို ပိတ်လိုက်လျှင် ထည့်ထားသမျှ ပျောက်သွားမည်။ ဆက်တင်များ › ကိုယ်ရေးကိုယ်တာ နှင့် ဒေတာ တွင် အရန်သိမ်းပါ သို့မဟုတ် အခြားဘရောက်ဇာကို သုံးပါ။';

  @override
  String get dismiss => 'ပိတ်ရန်';

  @override
  String get lentTitle => 'ဝါတွင်း';

  @override
  String get lentViewsSubtitle => 'ဝါတွင်းရက်၊ ဥပုသ်နေ့နှင့် လပြည့်နေ့များ';

  @override
  String lentDayOf(String day, String total) {
    return '$total ရက်အနက် $day ရက်မြောက်';
  }

  @override
  String get lentBeginsToday => 'ယနေ့ ဝါဆိုနေ့ ဖြစ်ပါသည်';

  @override
  String get lentEndsToday => 'ယနေ့ ဝါကျွတ်နေ့ ဖြစ်ပါသည်';

  @override
  String lentBeginsIn(String days) {
    return 'ဝါဆိုရန် $days ရက် လိုပါသည်';
  }

  @override
  String lentDaysLeft(String days) {
    return 'ဝါကျွတ်ရန် $days ရက် လိုပါသည်';
  }

  @override
  String get lentNextSabbath => 'နောက်ဥပုသ်နေ့';

  @override
  String lentSabbathsLeft(String count) {
    return 'ဥပုသ်နေ့ $count ရက် ကျန်ပါသည်';
  }

  @override
  String get lentNextFullMoon => 'နောက်လပြည့်နေ့';

  @override
  String get lentSabbaths => 'ဝါတွင်း ဥပုသ်နေ့များ';

  @override
  String get lentSabbathsFooter => 'အမှန်ခြစ်ပါသောနေ့များမှာ ကုသိုလ်မှတ်တမ်းတွင် သီလ သို့မဟုတ် ဘာဝနာ မှတ်ထားသောနေ့များ ဖြစ်ပါသည်။';

  @override
  String lentKept(String kept, String total) {
    return '$total ရက်အနက် $kept ရက် ဆောက်တည်ပြီး';
  }

  @override
  String get lentFullMoons => 'လပြည့်နေ့များ';

  @override
  String get lentBegins => 'ဝါဆို';

  @override
  String get lentEnds => 'ဝါကျွတ်';

  @override
  String get skyLocation => 'တည်နေရာ';

  @override
  String get skyLocationFooter => 'နေထွက်၊ နေဝင်နှင့် လထွက်ချိန်များကို ဤမြို့အတွက် သင့်ဖုန်းထဲမှာပဲ တွက်ပါသည်။ GPS သို့မဟုတ် သင့်တည်နေရာကို မသုံးပါ။';

  @override
  String get skyLocationMyanmar => 'မြန်မာနိုင်ငံ';

  @override
  String get skyLocationAbroad => 'နိုင်ငံခြား';

  @override
  String get skyLocationNotSet => 'မရွေးရသေး';

  @override
  String get skyTitle => 'နေနှင့်လ';

  @override
  String get sunrise => 'နေထွက်';

  @override
  String get sunset => 'နေဝင်';

  @override
  String get moonrise => 'လထွက်';

  @override
  String get moonset => 'လဝင်';

  @override
  String get skyNoneToday => 'ယနေ့ မရှိ';

  @override
  String get preceptsUntilDawn => 'အရုဏ်တက်ချိန်ထိ ဥပုသ်';

  @override
  String preceptsDawnOn(String date) {
    return '$date အရုဏ်တက်';
  }

  @override
  String dailySummarySun(String rise, String set) {
    return 'နေထွက် $rise · နေဝင် $set';
  }

  @override
  String get peopleTitle => 'လူများ';

  @override
  String get peopleViewsSubtitle => 'မွေးနေ့၊ အသက်နှင့် မွေးနံ';

  @override
  String get peopleEmpty => 'မိသားစုနှင့် မိတ်ဆွေများကို ထည့်ပြီး သူတို့၏ အင်္ဂလိပ်နှင့် မြန်မာ မွေးနေ့၊ အသက်နှင့် မွေးနံများကို မှတ်ထားပါ။';

  @override
  String get peopleAdd => 'လူ ထည့်ရန်';

  @override
  String get personNew => 'လူသစ်';

  @override
  String get personEdit => 'ပြင်ဆင်ရန်';

  @override
  String get personRelation => 'တော်စပ်ပုံ';

  @override
  String get personRelationHint => 'အမေ၊ သူငယ်ချင်း…';

  @override
  String get birthday => 'မွေးနေ့';

  @override
  String get personCelebratesWestern => 'အင်္ဂလိပ်';

  @override
  String get personCelebratesMyanmar => 'မြန်မာ';

  @override
  String get personCelebratesBoth => 'နှစ်မျိုးလုံး';

  @override
  String get personRemind => 'သတိပေးရန်';

  @override
  String get personRemindFooter => 'မွေးနေ့တိုင်း မနက် ၈ နာရီတွင် အသိပေးပါမည်။';

  @override
  String personTurns(String age) {
    return '$age နှစ်ပြည့်';
  }

  @override
  String personAge(String age) {
    return 'အသက် $age နှစ်';
  }

  @override
  String personTurnsToday(String age) {
    return 'ယနေ့ $age နှစ်ပြည့်';
  }

  @override
  String personDeleteQuestion(String name) {
    return '$name ကို ဖျက်မလား။';
  }

  @override
  String birthdayOf(String name) {
    return '$name ၏ မွေးနေ့';
  }

  @override
  String myanmarBirthdayOf(String name) {
    return '$name ၏ မြန်မာ မွေးနေ့';
  }

  @override
  String get birthdays => 'မွေးနေ့များ';

  @override
  String get autoBackupTitle => 'အလိုအလျောက် အရန်သိမ်းရန်';

  @override
  String autoBackupFooter(String count) {
    return 'သင်ရွေးထားသော Google Drive သို့မဟုတ် iCloud Drive ကဲ့သို့ ဖိုင်တွဲထဲသို့ အချိန်ရောက်သည့်အခါ အရန်ဖိုင် သိမ်းပေးပါမည်။ နေ့စဉ် နောက်ကွယ်တွင် (သို့) အက်ပ်ဖွင့်သည့်အခါ သိမ်းပါသည်။ နောက်ဆုံး $count ခုကို ထားရှိပြီး သင်ကိုယ်တိုင် သိမ်းထားသော ဖိုင်များကို မထိပါ။';
  }

  @override
  String get autoBackupFolder => 'ဖိုင်တွဲ';

  @override
  String get autoBackupChooseFolder => 'ဖိုင်တွဲ ရွေးရန်';

  @override
  String get autoBackupWeekly => 'အပတ်စဉ်';

  @override
  String get autoBackupMonthly => 'လစဉ်';

  @override
  String get autoBackupLast => 'နောက်ဆုံး အရန်သိမ်းချိန်';

  @override
  String get autoBackupNever => 'မရှိသေး';

  @override
  String get autoBackupFailed => 'ဖိုင်တွဲထဲ မသိမ်းနိုင်ပါ။ ဖိုင်တွဲကို ပြန်ရွေးပါ။';

  @override
  String get autoBackupRestore => 'အလိုအလျောက် အရန်ဖိုင်မှ ပြန်ယူရန်';

  @override
  String get autoBackupNone => 'ဤဖိုင်တွဲတွင် အလိုအလျောက် အရန်ဖိုင် မရှိသေးပါ။';

  @override
  String get autoBackupWeb => 'အလိုအလျောက် အရန်သိမ်းခြင်းသည် Android သို့မဟုတ် iOS အက်ပ်တွင်သာ ရပါသည်။ ဤနေရာတွင် ယခု အရန်သိမ်းရန် ဖြင့် ဖိုင်ကို ဒေါင်းလုဒ်ယူပါ။';

  @override
  String get installApp => 'အက်ပ်အဖြစ် ထည့်ရန်';

  @override
  String get installAppSubtitle => 'ပင်မစခရင်မှ ဖွင့်နိုင်ပြီး အင်တာနက်မရှိလည်း သုံးနိုင်သည်';

  @override
  String get installIosTitle => 'ပင်မစခရင်သို့ ထည့်ရန်';

  @override
  String get installIosStep1 => 'Safari ၏ toolbar ရှိ Share ခလုတ်ကို နှိပ်ပါ။';

  @override
  String get installIosStep2 => 'Add to Home Screen ကိုရွေးပြီး Add ကိုနှိပ်ပါ။';

  @override
  String get installBanner => 'မြန်မာပြက္ခဒိန်ကို ဤစက်တွင် ထည့်မလား။';

  @override
  String get installBannerAction => 'ထည့်ရန်';

  @override
  String get yearPlanner => 'တစ်နှစ်စာ ပြက္ခဒိန်';

  @override
  String get yearPlannerHint => 'လအားလုံး၊ ရုံးပိတ်ရက်များ၊ ဥပုသ်နေ့များ၊ လပြည့်နှင့် လကွယ်နေ့များကို စာမျက်နှာတစ်ခုတည်းတွင် ပြပါသည်။';

  @override
  String get yearPlannerPortrait => 'ဒေါင်လိုက်';

  @override
  String get yearPlannerLandscape => 'အလျားလိုက်';

  @override
  String get yearPlannerPrint => 'ပုံနှိပ်ရန်';

  @override
  String get yearPlannerPublicHolidays => 'ရုံးပိတ်ရက်များ';

  @override
  String yearPlannerMyanmarYears(String years) {
    return 'မြန်မာနှစ် $years';
  }

  @override
  String get yearPlannerFailed => 'တစ်နှစ်စာ ပြက္ခဒိန် မပြုလုပ်နိုင်ပါ။ ထပ်စမ်းကြည့်ပါ။';

  @override
  String get sabbathPractice => 'ဥပုသ်ကျင့်စဉ်';

  @override
  String get sabbathPracticeSubtitle => 'သီလနှင့် ဘာဝနာ အချိန်မှတ်';

  @override
  String sabbathPracticeNextSabbath(String date) {
    return 'ဥပုသ်နေ့ မဟုတ်ပါ။ နောက်ဥပုသ်နေ့ - $date။';
  }

  @override
  String get preceptsFive => 'ငါးပါးသီလ';

  @override
  String get preceptsEight => 'ရှစ်ပါးသီလ';

  @override
  String get preceptsFooter => 'ဆောက်တည်သည့် သီလတစ်ပါးချင်းကို အမှန်ခြစ်ပါ။ ယနေ့အတွက်သာ မှတ်ထားပါသည်။';

  @override
  String get preceptsLog => 'သီလဆောက်တည်ကြောင်း မှတ်ရန်';

  @override
  String get meritLogged => 'ကုသိုလ်မှတ်တမ်းတွင် မှတ်ပြီးပါပြီ';

  @override
  String get meditationLength => 'ကြာချိန်';

  @override
  String get meditationInterval => 'ကြားခေါင်းလောင်း';

  @override
  String get meditationIntervalOff => 'မထိုး';

  @override
  String get meditationStart => 'စတင်ရန်';

  @override
  String get meditationPause => 'ခဏရပ်ရန်';

  @override
  String get meditationResume => 'ဆက်ရန်';

  @override
  String get meditationEnd => 'ရပ်ရန်';

  @override
  String get meditationAgain => 'ထပ်ထိုင်ရန်';

  @override
  String meditationDone(String minutes) {
    return '$minutes ထိုင်ခဲ့ပါသည်။';
  }

  @override
  String meditationLog(String minutes) {
    return 'ဘာဝနာ $minutes မှတ်ရန်';
  }

  @override
  String get meditationEndTitle => 'ဘာဝနာ ပြီးပါပြီ';

  @override
  String meditationEndBody(String minutes) {
    return '$minutes ထိုင်ချိန် ပြည့်ပါပြီ။';
  }

  @override
  String get meditationFooter => 'အချိန်မှတ်နေစဉ် ဖန်သားပြင် ပိတ်မသွားပါ။ အက်ပ်မှ ထွက်ထားလျှင် အချိန်ပြည့်သည့်အခါ အသိပေးချက်ဖြင့် ခေါင်းလောင်းထိုးပါမည်။';

  @override
  String get meditationFooterWeb => 'ဤ tab ကို ဖွင့်ထားပါ။ ခေါင်းလောင်းကို ဤနေရာတွင် ထိုးပါမည်။';

  @override
  String get preceptKillingPali => 'ပါဏာတိပါတာ ဝေရမဏီ';

  @override
  String get preceptKilling => 'သူ့အသက်ကို သတ်ခြင်းမှ ရှောင်ကြဉ်ပါမည်။';

  @override
  String get preceptStealingPali => 'အဒိန္နာဒါနာ ဝေရမဏီ';

  @override
  String get preceptStealing => 'သူ့ဥစ္စာကို မပေးဘဲ ယူခြင်းမှ ရှောင်ကြဉ်ပါမည်။';

  @override
  String get preceptSexualMisconductPali => 'ကာမေသု မိစ္ဆာစာရာ ဝေရမဏီ';

  @override
  String get preceptSexualMisconduct => 'ကာမဂုဏ်တို့၌ မှားယွင်းစွာ ကျင့်ခြင်းမှ ရှောင်ကြဉ်ပါမည်။';

  @override
  String get preceptChastityPali => 'အဗြဟ္မစရိယာ ဝေရမဏီ';

  @override
  String get preceptChastity => 'မမြတ်သော အကျင့် (မေထုန်) မှ ရှောင်ကြဉ်ပါမည်။';

  @override
  String get preceptFalseSpeechPali => 'မုသာဝါဒါ ဝေရမဏီ';

  @override
  String get preceptFalseSpeech => 'မဟုတ်မမှန် ပြောဆိုခြင်းမှ ရှောင်ကြဉ်ပါမည်။';

  @override
  String get preceptIntoxicantsPali => 'သုရာမေရယ မဇ္ဇပမာဒဋ္ဌာနာ ဝေရမဏီ';

  @override
  String get preceptIntoxicants => 'မေ့လျော့စေတတ်သော သေရည်သေရက် သောက်စားခြင်းမှ ရှောင်ကြဉ်ပါမည်။';

  @override
  String get preceptEatingAfterNoonPali => 'ဝိကာလဘောဇနာ ဝေရမဏီ';

  @override
  String get preceptEatingAfterNoon => 'နေလွဲညစာ စားခြင်းမှ ရှောင်ကြဉ်ပါမည်။';

  @override
  String get preceptEntertainmentPali => 'နစ္စ ဂီတ ဝါဒိတ ဝိသူကဒဿန မာလာ ဂန္ဓ ဝိလေပန ဓာရဏ မဏ္ဍန ဝိဘူသနဋ္ဌာနာ ဝေရမဏီ';

  @override
  String get preceptEntertainment => 'က ခုန် တီးမှုတ်ခြင်း၊ ပွဲကြည့်ခြင်းနှင့် ပန်း နံ့သာ အလှကုန်တို့ဖြင့် ပြင်ဆင်ခြင်းမှ ရှောင်ကြဉ်ပါမည်။';

  @override
  String get preceptLuxuriousSeatsPali => 'ဥစ္စာသယန မဟာသယနာ ဝေရမဏီ';

  @override
  String get preceptLuxuriousSeats => 'မြင့်မြတ်ခမ်းနားသော နေရာ အိပ်ရာတို့မှ ရှောင်ကြဉ်ပါမည်။';

  @override
  String get countdowns => 'ရေတွက်နေသည့်နေ့များ';

  @override
  String get countdownPin => 'ပင်မစာမျက်နှာတွင် ရက်ရေတွက်ရန်';

  @override
  String get countdownPinSubtitle => 'ကျန်ရက်ကို ပင်မစာမျက်နှာနှင့် Countdown ဝစ်ဂျက်တွင် ပြမည်';

  @override
  String get countdownsManage => 'ရေတွက်နေသည့်နေ့များ စီမံရန်';

  @override
  String get countdownsEmpty => 'ရေတွက်ရန် မရှိသေးပါ။ အားလပ်ရက်၊ ပွဲ သို့မဟုတ် လူတစ်ဦး၏ စာမျက်နှာတွင် “ပင်မစာမျက်နှာတွင် ရက်ရေတွက်ရန်” ကို ဖွင့်ပါ။';

  @override
  String get countdownPassed => 'ကျော်လွန်ပြီ';

  @override
  String get countdownRemove => 'ဖယ်ရှားရန်';

  @override
  String get widgetCountdownPinned => 'အနီးဆုံး ရေတွက်နေသည့်နေ့';

  @override
  String get watchCityFromPhone => 'ဖုန်းအတိုင်း';

  @override
  String watchCityFromPhoneNamed(String city) {
    return 'ဖုန်းအတိုင်း ($city)';
  }
}
