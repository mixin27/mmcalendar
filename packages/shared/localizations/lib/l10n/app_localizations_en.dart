// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get about => 'About';

  @override
  String get add => 'Add';

  @override
  String get addEvent => 'Add event';

  @override
  String get allDay => 'All day';

  @override
  String get alternativeCalculationMethod => 'Alternative calculation method';

  @override
  String get alwaysUseDarkTheme => 'Always use dark theme';

  @override
  String get alwaysUseLightTheme => 'Always use light theme';

  @override
  String get analytics => 'Analytics';

  @override
  String get analyticsDisabledChangeInSettings => 'Analytics disabled. You can change this in Settings.';

  @override
  String get analyticsDisabledInSettings => 'Analytics disabled. You can enable it in Settings.';

  @override
  String get analyticsEnabledChangeInSettings => 'Thank you! Analytics enabled. You can change this in Settings.';

  @override
  String get anniversary_days => 'Anniversary Days';

  @override
  String get appLanguage => 'App Language';

  @override
  String get apply => 'Apply';

  @override
  String get appUpdates => 'App Updates';

  @override
  String get appVersion => 'App Version';

  @override
  String get appearance => 'Appearance';

  @override
  String get arithmetic => 'Arithmetic';

  @override
  String get astrological_information => 'Astrological Information';

  @override
  String get astrology => 'Astrology';

  @override
  String get britishCalendarSystem => 'British calendar system';

  @override
  String get buddhist_era => 'Buddhist Era (BE)';

  @override
  String get calculate => 'Calculate';

  @override
  String get calendar => 'Calendar';

  @override
  String get calendarChooseMonth => 'Choose month';

  @override
  String calendarDaysAgo(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String daysString = daysNumberFormat.format(days);

    return '$daysString days ago';
  }

  @override
  String calendarDaysFromToday(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String daysString = daysNumberFormat.format(days);

    return '$daysString days from today';
  }

  @override
  String calendarDaysShort(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String daysString = daysNumberFormat.format(days);

    return '$daysString d';
  }

  @override
  String calendarEventCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString events',
      one: '1 event',
    );
    return '$_temp0';
  }

  @override
  String get calendarFullDayDetails => 'Full day details';

  @override
  String get calendarFullDayDetailsSubtitle => 'Astrology, Buddhist calendar, AI prompt';

  @override
  String calendarInDays(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String daysString = daysNumberFormat.format(days);

    return 'in $daysString days';
  }

  @override
  String get calendarJumpToMonth => 'Jump to month';

  @override
  String calendarLabelCopied(String label) {
    return '$label copied!';
  }

  @override
  String get calendarLanguage => 'Calendar Language';

  @override
  String calendarMakeYourCalendar(String year) {
    return 'Make your $year calendar';
  }

  @override
  String get calendarNextYear => 'Next year';

  @override
  String get calendarPreviousYear => 'Previous year';

  @override
  String get calendarStudio => 'Calendar Studio';

  @override
  String get calendarToggleDayDetails => 'Show or hide day details';

  @override
  String get calendarType => 'Calendar Type';

  @override
  String get calendarTypeBritish => 'British';

  @override
  String get calendarTypeGregorian => 'Gregorian';

  @override
  String get calendarTypeJulian => 'Julian';

  @override
  String get calendar_configuration => 'Calendar Configuration';

  @override
  String get calendarUpcoming => 'Upcoming';

  @override
  String get cancel => 'Cancel';

  @override
  String get categories => 'Categories';

  @override
  String get category => 'Category';

  @override
  String get checkAgain => 'Check Again';

  @override
  String get checkFailed => 'Check failed';

  @override
  String get checkForNewVersionsAndUpdateSettings => 'Check for new versions and update settings';

  @override
  String get checkForUpdates => 'Check for Updates';

  @override
  String get choose_your_view => 'Choose Your View';

  @override
  String get clear => 'Clear';

  @override
  String get clearPromoDataDebug => 'Clear Promo Data (Debug)';

  @override
  String get close => 'Close';

  @override
  String get colour => 'Colour';

  @override
  String get comingSoon => 'Coming Soon';

  @override
  String get consentDescription => 'Myanmar Calendar would like to collect analytics and crash reports to help improve your experience.\n\nThis data is never shared with third parties.';

  @override
  String get consentDialogDescription => 'Myanmar Calendar would like to collect analytics and crash reports to help improve your experience. This data is never shared with third parties.\n\nYou can change these settings anytime in Settings > Privacy & Data.';

  @override
  String get consentSettingsHint => 'You can change these settings anytime in Settings > Privacy & Data';

  @override
  String get convert => 'Convert';

  @override
  String get converter => 'Converter';

  @override
  String get converterBirth => 'Birth';

  @override
  String get converterConvertTab => 'Convert';

  @override
  String get birthDate => 'Birth date';

  @override
  String get birthBeforeNoon => 'Before noon';

  @override
  String get birthAfterNoon => 'After noon';

  @override
  String birthBornOn(String weekday) {
    return 'Born on $weekday';
  }

  @override
  String birthAnimal(String sign) {
    String _temp0 = intl.Intl.selectLogic(
      sign,
      {
        'sunday': 'Garuda',
        'monday': 'Tiger',
        'tuesday': 'Lion',
        'wednesday': 'Tusked elephant',
        'rahu': 'Tuskless elephant',
        'thursday': 'Rat',
        'friday': 'Guinea pig',
        'saturday': 'Naga',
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
        'sunday': 'Sun',
        'monday': 'Moon',
        'tuesday': 'Mars',
        'wednesday': 'Mercury',
        'rahu': 'Rahu',
        'thursday': 'Jupiter',
        'friday': 'Venus',
        'saturday': 'Saturn',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get birthAge => 'Age';

  @override
  String get birthNextBirthday => 'Next birthday';

  @override
  String get birthMyanmarBirthday => 'Myanmar birthday';

  @override
  String get birthMyanmarFooter => 'The same Myanmar month and day each year. A new-moon birthday falls on the month\'s new moon, and First Waso on Waso.';

  @override
  String get converterAddSub => 'Add/Sub';

  @override
  String get converterConvertedDate => 'Converted date';

  @override
  String get converterDateArithmetic => 'Date arithmetic';

  @override
  String get converterDateDifference => 'Date difference';

  @override
  String converterDaysUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'days',
      one: 'day',
    );
    return '$_temp0';
  }

  @override
  String get converterDifference => 'Difference';

  @override
  String get converterEnd => 'End';

  @override
  String get converterEnterMyanmarDate => 'Enter a Myanmar year, month and day.';

  @override
  String get converterEnterWholeNumber => 'Enter a whole number above 0.';

  @override
  String get converterFrom => 'From';

  @override
  String converterInDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'in $countString days',
      one: 'in 1 day',
    );
    return '$_temp0';
  }

  @override
  String get converterMonthDayRange => 'Month is 0–14 and day is 1–30.';

  @override
  String get converterMonthFooter => 'Month: 0 = First Waso, 1–12 = Tagu to Tabaung, 13 = Late Tagu, 14 = Second Waso.';

  @override
  String get converterMoonPhase => 'Moon phase';

  @override
  String get converterMyanmarDate => 'Myanmar date';

  @override
  String get converterMyanmarToWestern => 'Myanmar → Western';

  @override
  String converterNextPhase(String name) {
    return 'Next $name';
  }

  @override
  String get converterResult => 'Result';

  @override
  String get converterStart => 'Start';

  @override
  String get converterStartFromToday => 'Start from today';

  @override
  String get converterSubtract => 'Subtract';

  @override
  String get converterSwapDates => 'Swap dates';

  @override
  String get converterTodayLower => 'today';

  @override
  String converterUnit(String unit) {
    String _temp0 = intl.Intl.selectLogic(
      unit,
      {
        'days': 'days',
        'weeks': 'weeks',
        'months': 'months',
        'years': 'years',
        'other': '$unit',
      },
    );
    return '$_temp0';
  }

  @override
  String get converterValue => 'Value';

  @override
  String get converterWesternToMyanmar => 'Western → Myanmar';

  @override
  String get copied => 'Copied';

  @override
  String get copy => 'Copy';

  @override
  String get crashReports => 'Crash Reports';

  @override
  String get create => 'Create';

  @override
  String get currentVersion => 'Current Version';

  @override
  String currentVersionWithBuild(Object version, Object build) {
    return 'Current: $version ($build)';
  }

  @override
  String get custom => 'Custom';

  @override
  String get dark => 'Dark';

  @override
  String get date => 'Date';

  @override
  String get day => 'Day';

  @override
  String get day_view => 'Day View';

  @override
  String get dayDetailsAddEvent => 'Add Event';

  @override
  String get dayDetailsAiHoroscopePrompt => 'AI Horoscope Prompt';

  @override
  String get dayDetailsAiHoroscopePromptSubtitle => 'Copy a ready-made prompt for this day';

  @override
  String get dayDetailsAiPromptHint => 'Paste this into any AI assistant (ChatGPT, Gemini, …) for a reading of the day. Nothing is sent from this app.';

  @override
  String get dayDetailsBuddhistCalendar => 'Buddhist Calendar';

  @override
  String get dayDetailsCopyPrompt => 'Copy Prompt';

  @override
  String get dayDetailsErrorLoadingEvents => 'Error loading events';

  @override
  String dayDetailsFailedToUpdateEvent(String error) {
    return 'Failed to update event: $error';
  }

  @override
  String dayDetailsFortnightDayPercentLit(String day, String percent) {
    return 'Day $day · $percent% lit';
  }

  @override
  String get dayDetailsJumpToDate => 'Jump to Date';

  @override
  String get dayDetailsLoadingEvents => 'Loading events…';

  @override
  String get dayDetailsMarkNotDone => 'Mark not done';

  @override
  String get dayDetailsNextDay => 'Next Day';

  @override
  String get dayDetailsNoEventsAddEvent => 'No events · Add event';

  @override
  String dayDetailsPercentLit(String percent) {
    return '$percent% lit';
  }

  @override
  String get dayDetailsPreviousDay => 'Previous Day';

  @override
  String get dayDetailsPromptCopied => 'Prompt copied to clipboard';

  @override
  String get dayDetailsPyathada => 'Pyathada';

  @override
  String get dayDetailsShareDay => 'Share Day';

  @override
  String get dayDetailsShareFailed => 'Failed to share';

  @override
  String get dayDetailsShareSubject => 'Please check myanmar calendar';

  @override
  String get dayDetailsSpecial => 'Special';

  @override
  String get dayDetailsYatyaza => 'Yatyaza';

  @override
  String get dayDetailsYearType => 'Type';

  @override
  String get days => 'Days';

  @override
  String get defaultCalculationMethod => 'Default calculation method';

  @override
  String get defaultLabel => 'Default';

  @override
  String get delete => 'Delete';

  @override
  String get deleteEvent => 'Delete event';

  @override
  String get deleteEventQuestion => 'Delete event?';

  @override
  String get description => 'Description';

  @override
  String get developer => 'Kyaw Zayar Tun';

  @override
  String get disableAll => 'Disable All';

  @override
  String get displayAnniversaryDaysIndicators => 'Display anniversary days indicators';

  @override
  String get displayAppInEnglish => 'Display app in English';

  @override
  String get displayAppInMyanmar => 'Display app in Myanmar';

  @override
  String get displayAstrologicalIndicators => 'Display astrological indicators';

  @override
  String displayCalendarIn(Object language) {
    return 'Display calendar in $language';
  }

  @override
  String get displayHolidayIndicators => 'Display holiday indicators';

  @override
  String get displayMyanmarCalendarDates => 'Display Myanmar calendar dates';

  @override
  String get displaySabbathIndicators => 'Display sabbath indicators';

  @override
  String get displayWesternCalendarDates => 'Display Western calendar dates';

  @override
  String get display_preferences => 'Display Preferences';

  @override
  String get edit => 'Edit';

  @override
  String get editEvent => 'Edit event';

  @override
  String get enableAll => 'Enable All';

  @override
  String get english => 'English';

  @override
  String get errorLoadingSettings => 'Error Loading Settings';

  @override
  String get errorTitle => 'Error';

  @override
  String errorWithMessage(Object error) {
    return 'Error: $error';
  }

  @override
  String get event => 'Event';

  @override
  String get events => 'Events';

  @override
  String get eventsAddReminder => 'Add reminder';

  @override
  String get eventsAddTagHint => 'Add a tag and press return';

  @override
  String get eventsBuiltInCategoriesFooter => 'Built-in categories can’t be changed.';

  @override
  String get eventsCategoryColour => 'Category colour';

  @override
  String get eventsCompleted => 'Completed';

  @override
  String get eventsCouldNotLoadEvent => 'Couldn’t load this event';

  @override
  String get eventsCreateEvent => 'Create Event';

  @override
  String get eventsCustomCategoriesEmptyFooter => 'Create categories for the events you keep.';

  @override
  String get eventsCustomCategoriesFooter => 'Tap a category to rename, recolour or delete it.';

  @override
  String eventsDayEventsSemantics(String date, int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$date, $countString events';
  }

  @override
  String get eventsDeleteCategory => 'Delete Category';

  @override
  String get eventsDeleteCategoryMessage => 'Its events are kept; they just stop being linked to this category.';

  @override
  String eventsDeleteCategoryQuestion(String name) {
    return 'Delete “$name”?';
  }

  @override
  String get eventsDeleteEventMessage => 'This event will be removed. This can’t be undone.';

  @override
  String get eventsDeleteThisOccurrence => 'Delete this occurrence';

  @override
  String get eventsDeleteThisOccurrenceQuestion => 'Delete this occurrence?';

  @override
  String get eventsEditCategory => 'Edit Category';

  @override
  String get eventsEditEventTitle => 'Edit Event';

  @override
  String eventsEventCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString events',
      one: '1 event',
    );
    return '$_temp0';
  }

  @override
  String get eventsEventCreated => 'Event created';

  @override
  String get eventsEventNotFound => 'Event not found';

  @override
  String get eventsEventUpdated => 'Event updated';

  @override
  String eventsEventWillBeRemoved(String title) {
    return '“$title” will be removed. This can’t be undone.';
  }

  @override
  String get eventsFillRequiredFields => 'Please fill in required fields';

  @override
  String get eventsJumpToToday => 'Jump to today';

  @override
  String get eventsMayHaveBeenDeleted => 'It may have been deleted.';

  @override
  String get eventsNewCategory => 'New Category';

  @override
  String eventsNoEventsOn(String date) {
    return 'No events on $date';
  }

  @override
  String get eventsNoResultsFound => 'No results found';

  @override
  String get eventsOccurrence => 'Occurrence';

  @override
  String get eventsOnlyThisOccurrenceRemoved => 'Only this occurrence will be removed.';

  @override
  String get eventsPickAColor => 'Pick a color';

  @override
  String get eventsPickADate => 'Pick a date';

  @override
  String get eventsPickAnotherDay => 'Pick another day or create one.';

  @override
  String get eventsReminderAtStart => 'at start';

  @override
  String eventsReminderDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString days',
      one: '$countString day',
    );
    return '$_temp0';
  }

  @override
  String eventsReminderHours(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString h';
  }

  @override
  String eventsReminderMinutes(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString min';
  }

  @override
  String get eventsRemoveReminder => 'Remove reminder';

  @override
  String get eventsReopenEvent => 'Reopen event';

  @override
  String get eventsRepeatsDaily => 'repeats daily';

  @override
  String eventsRepeatsEveryNDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'repeats every $countString days';
  }

  @override
  String eventsRepeatsEveryNMonths(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'repeats every $countString months';
  }

  @override
  String eventsRepeatsEveryNWeeks(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'repeats every $countString weeks';
  }

  @override
  String eventsRepeatsEveryNYears(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'repeats every $countString years';
  }

  @override
  String get eventsRepeatsMonthly => 'repeats monthly';

  @override
  String get eventsRepeatsWeekly => 'repeats weekly';

  @override
  String get eventsRepeatsYearly => 'repeats yearly';

  @override
  String get eventsResults => 'Results';

  @override
  String get eventsSaveChanges => 'Save Changes';

  @override
  String get eventsSaving => 'Saving…';

  @override
  String get eventsSearchEvents => 'Search events';

  @override
  String get eventsSearchPromptHint => 'Type title or description';

  @override
  String get eventsTryDifferentKeyword => 'Try a different keyword';

  @override
  String get failedToFetchHolidayConfig => 'Failed to fetch holiday config from server.';

  @override
  String failedToInitializeApp(Object error) {
    return 'Failed to initialize the app:\n\n$error';
  }

  @override
  String get fetchRemoteConfigNowAndCheckAgain => 'Fetch remote config now and check again';

  @override
  String get forceRefreshHolidayConfigDescription => 'Force refresh and apply holiday overrides from Remote Config';

  @override
  String get forceRefreshUpdateConfig => 'Force Refresh Update Config';

  @override
  String get general => 'General';

  @override
  String get goBack => 'Go back';

  @override
  String get goToHome => 'Go to Home';

  @override
  String get go_to_today => 'Go To Today';

  @override
  String get gregorianCalendarSystem => 'Gregorian calendar system';

  @override
  String get helpImproveBySharingAnalytics => 'Help improve the app by sharing usage analytics';

  @override
  String get helpUsImprove => 'Help Us Improve';

  @override
  String holidayConfigRefreshed(Object status, Object customCount, Object disabledCount) {
    return 'Holiday config refreshed ($status). Custom: $customCount, Disabled: $disabledCount';
  }

  @override
  String get holidayConfigRemote => 'Holiday Config (Remote)';

  @override
  String get holidays => 'Holidays';

  @override
  String get home => 'Home';

  @override
  String get homeWidgets => 'Home Widgets';

  @override
  String get home_screen_widget => 'Home Screen Widget';

  @override
  String get hours => 'Hours';

  @override
  String hoursValue(Object value) {
    return '$value hours';
  }

  @override
  String get icon => 'Icon';

  @override
  String get initializationErrorTitle => 'Initialization Error';

  @override
  String get julianCalendarSystem => 'Julian calendar system';

  @override
  String get language => 'Language';

  @override
  String lastCheckedAt(Object time) {
    return 'Last checked: $time';
  }

  @override
  String get later => 'Later';

  @override
  String latestVersionWithBuild(Object version, Object build) {
    return 'Latest: $version ($build)';
  }

  @override
  String get light => 'Light';

  @override
  String get loading => 'Loading...';

  @override
  String get loadingSettings => 'Loading settings...';

  @override
  String get location => 'Location';

  @override
  String get mahabote => 'Mahabote';

  @override
  String get markAsPending => 'Mark as pending';

  @override
  String get markComplete => 'Mark complete';

  @override
  String get matchSystemTheme => 'Match system theme';

  @override
  String get month => 'Month';

  @override
  String get months => 'Months';

  @override
  String get moon => 'Moon';

  @override
  String get moon_phase => 'Moon Phase';

  @override
  String get myanmar => 'Myanmar';

  @override
  String get myanmarCalendar => 'Myanmar Calendar';

  @override
  String get myanmar_era => 'Myanmar Era (ME)';

  @override
  String get nagahle => 'Nagahle';

  @override
  String get nakhat => 'Nakhat';

  @override
  String get name => 'Name';

  @override
  String get never => 'Never';

  @override
  String get newEvent => 'New Event';

  @override
  String get next_month => 'Next Month';

  @override
  String get nextYear => 'Next Year';

  @override
  String get noChanges => 'no changes';

  @override
  String get none => 'None';

  @override
  String get openSourceLicenses => 'Open Source Licenses';

  @override
  String get openStore => 'Open Store';

  @override
  String get others => 'Others';

  @override
  String get pageNotFound => 'Page not found';

  @override
  String get preferShanYear => 'Prefer Shan Year';

  @override
  String get englishWesternDates => 'English for Western Dates';

  @override
  String get englishWesternDatesDescription => 'Western month names and numbers in English (October 2026) whatever the calendar language; Myanmar dates keep their own.';

  @override
  String get preferShanYearDescription => 'Display Shan calendar year instead of Myanmar year in Shan language';

  @override
  String get previous_month => 'Previous Month';

  @override
  String get previousYear => 'Previous Year';

  @override
  String get priority => 'Priority';

  @override
  String get privacyAndData => 'Privacy & Data';

  @override
  String get privacyDataUsageDescription => 'This data is used only for app improvement and is never shared with third parties.';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get privacyPolicyContentHint => 'App privacy & policy contents will be here.';

  @override
  String get promoDataClearedRestartApp => 'Promo data cleared! Restart app to see onboarding.';

  @override
  String get refresh => 'Refresh';

  @override
  String get releaseNotes => 'Release Notes';

  @override
  String get reminders => 'Reminders';

  @override
  String get repeat => 'Repeat';

  @override
  String get reset => 'Reset';

  @override
  String get resetAllSettings => 'Reset All Settings';

  @override
  String get resetOnboardingAnnouncements => 'Reset onboarding & announcements';

  @override
  String get resetSettingsConfirmation => 'This will reset all settings to their default values. This action cannot be undone.';

  @override
  String get resetSettingsQuestion => 'Reset Settings?';

  @override
  String get retry => 'Retry';

  @override
  String get sabbath => 'Sabbath';

  @override
  String get sasanaYearType => 'Sasana Year Type';

  @override
  String get sasana_year => 'Sasana Year';

  @override
  String get save => 'Save';

  @override
  String get select => 'Select';

  @override
  String get sendCrashReportsToHelpFixIssues => 'Send crash reports to help fix issues';

  @override
  String get settings => 'Settings';

  @override
  String get settingsResetSuccessfully => 'Settings reset successfully';

  @override
  String get share => 'Share';

  @override
  String get showAnniversaryDays => 'Show Anniversary Days';

  @override
  String get showAstrology => 'Show Astrology';

  @override
  String get showHolidays => 'Show Holidays';

  @override
  String get showMyanmarDates => 'Show Myanmar Dates';

  @override
  String get showSabbath => 'Show Sabbath';

  @override
  String get showWesternDates => 'Show Western Dates';

  @override
  String get somethingWentWrong => 'Oops! Something went wrong';

  @override
  String get special_days => 'Special Days';

  @override
  String get system => 'System';

  @override
  String get tags => 'Tags';

  @override
  String telegramUserLabel(Object userName) {
    return 'TG: $userName';
  }

  @override
  String get themeMode => 'Theme Mode';

  @override
  String get theme_preset => 'Theme Preset';

  @override
  String get time => 'Time';

  @override
  String get timezoneOffset => 'Timezone Offset';

  @override
  String get timezoneOffsetExample => 'e.g., 6.5 for Myanmar Time (UTC+6:30)';

  @override
  String get title => 'Title';

  @override
  String get today => 'Today';

  @override
  String get tomorrow => 'Tomorrow';

  @override
  String get tryAgain => 'Try Again';

  @override
  String typeValue(Object value) {
    return 'Type $value';
  }

  @override
  String get unableToOpenUpdatePage => 'Unable to open the update page.';

  @override
  String get unexpectedError => 'Unexpected error occurred';

  @override
  String get unknown => 'Unknown';

  @override
  String get unsupportedPlatform => 'Unsupported platform';

  @override
  String get upToDate => 'Up to date';

  @override
  String get update => 'Update';

  @override
  String get updateAvailable => 'Update available';

  @override
  String get updateCheckDisabled => 'Update check disabled';

  @override
  String get updateNow => 'Update Now';

  @override
  String get updateRequired => 'Update required';

  @override
  String get updated => 'updated';

  @override
  String get useCurrentRemoteConfigValues => 'Use current remote config values';

  @override
  String versionLabel(Object version) {
    return 'Version $version';
  }

  @override
  String get viewAllLicenses => 'View all licenses';

  @override
  String get viewPrivacyPolicy => 'View privacy & policy';

  @override
  String get views => 'Views';

  @override
  String get viewsDayViewSubtitle => 'Everything about one day';

  @override
  String get viewsNextWeek => 'Next Week';

  @override
  String get viewsPreviousWeek => 'Previous Week';

  @override
  String get viewsThisWeek => 'This Week';

  @override
  String get viewsThisYear => 'This Year';

  @override
  String get viewsViewFullMonth => 'View Full Month';

  @override
  String get viewsWeekViewSubtitle => 'Seven days with Myanmar dates and the moon';

  @override
  String get viewsYearViewSubtitle => 'All 12 months with holiday counts';

  @override
  String get week => 'Week';

  @override
  String get week_view => 'Week View';

  @override
  String get weekday => 'Weekday';

  @override
  String weekNumber(int number) {
    final intl.NumberFormat numberNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Week $numberString';
  }

  @override
  String get weeks => 'Weeks';

  @override
  String get widgetSettings => 'Widget Settings';

  @override
  String get year => 'Year';

  @override
  String get year_name => 'Year Name';

  @override
  String get year_view => 'Year View';

  @override
  String get years => 'Years';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get settingsAppLanguageFooter => 'Menus, buttons and messages.';

  @override
  String get settingsCalendarLanguageFooter => 'Dates, month and weekday names, lunar days, holidays and moon phases everywhere in the app, including widgets.';

  @override
  String get settingsCalendarGrid => 'Calendar grid';

  @override
  String get settingsGridLayoutTab => 'Layout';

  @override
  String get settingsGridThemeTab => 'Theme';

  @override
  String get settingsGridFitNote => 'Every style fits the screen: rows take the height that is left above the day sheet.';

  @override
  String get settingsGridThemeFooter => 'A theme colours the month header, weekday row and grid, and works with every layout. The day sheet keeps the app’s colours.';

  @override
  String get settingsGridShowMotif => 'Show motif';

  @override
  String get gridAuspiceGood => 'Good';

  @override
  String get gridAuspiceCareful => 'Careful';

  @override
  String get gridLayoutAlmanacTitle => 'Almanac';

  @override
  String get gridLayoutAlmanacDescription => 'Lunar day, moon, holidays and events, with a strip for Sabbath and good or careful days.';

  @override
  String get gridLayoutMonthRegionsTitle => 'Myanmar months';

  @override
  String get gridLayoutMonthRegionsDescription => 'Each Myanmar month tinted as a region, named where it begins.';

  @override
  String get gridLayoutFocusWeekTitle => 'Focus week';

  @override
  String get gridLayoutFocusWeekDescription => 'A compact month; the selected week opens to show the day\'s details.';

  @override
  String get gridLayoutAuspiceTitle => 'Auspice';

  @override
  String get gridLayoutAuspiceDescription => 'Days tinted by Yatyaza, Pyathada and the other astrological days.';

  @override
  String get gridLayoutMoonBandTitle => 'Moon band';

  @override
  String get gridLayoutMoonBandDescription => 'The moon as a band under each week, brightest at the full moon.';

  @override
  String get gridLayoutHeroTodayTitle => 'Hero today';

  @override
  String get gridLayoutHeroTodayDescription => 'A quiet month with the selected day as a large card under it.';

  @override
  String get gridLayoutWeekRibbonsTitle => 'Week ribbons';

  @override
  String get gridLayoutWeekRibbonsDescription => 'Each week as a card, with its events as bars under their days.';

  @override
  String get gridLayoutDetailedTitle => 'Detailed';

  @override
  String get gridLayoutDetailedDescription => 'Lunar day, holiday name, moon and events in every day.';

  @override
  String get gridLayoutCleanTitle => 'Clean';

  @override
  String get gridLayoutCleanDescription => 'Numbers first; the moon only on moon days.';

  @override
  String get gridLayoutClassicTitle => 'Classic';

  @override
  String get gridLayoutClassicDescription => 'The original tiles and coloured dots.';

  @override
  String get gridLayoutDetailedV2Title => 'Detailed v2';

  @override
  String get gridLayoutDetailedV2Description => 'Detailed, calmer: no lines, the moon only on moon days.';

  @override
  String get gridLayoutLunarFirstTitle => 'Lunar first';

  @override
  String get gridLayoutLunarFirstDescription => 'The lunar day large, the date small in the corner.';

  @override
  String get gridLayoutMinimalTitle => 'Minimal';

  @override
  String get gridLayoutMinimalDescription => 'The date and one status dot.';

  @override
  String get gridLayoutMoonStripTitle => 'Moon strip';

  @override
  String get gridLayoutMoonStripDescription => 'Tonight’s moon in every day.';

  @override
  String get gridLayoutAgendaTitle => 'Agenda';

  @override
  String get gridLayoutAgendaDescription => 'Event titles and holidays inside the days.';

  @override
  String get gridLayoutClassicPrintTitle => 'Classic print';

  @override
  String get gridLayoutClassicPrintDescription => 'A ruled table like a wall calendar.';

  @override
  String get gridLayoutTilesTitle => 'Tiles';

  @override
  String get gridLayoutTilesDescription => 'Every day a card; holidays and Sabbath tinted.';

  @override
  String get gridLayoutMoonlightTitle => 'Moonlight';

  @override
  String get gridLayoutMoonlightDescription => 'Days glow brighter toward the full moon.';

  @override
  String get gridLayoutSplitTitle => 'Split';

  @override
  String get gridLayoutSplitDescription => 'The date and the lunar day, split diagonally.';

  @override
  String get gridLayoutPosterTitle => 'Poster';

  @override
  String get gridLayoutPosterDescription => 'Big, bold numbers you can read from afar.';

  @override
  String get gridLayoutMoonRingTitle => 'Moon ring';

  @override
  String get gridLayoutMoonRingDescription => 'A ring around each date fills with moonlight.';

  @override
  String get gridLayoutAstrologyTitle => 'Astrology';

  @override
  String get gridLayoutAstrologyDescription => 'Astrological days and holidays as tags.';

  @override
  String get gridThemeAppTitle => 'App colours';

  @override
  String get gridThemeAppDescription => 'The app’s own colours and accent.';

  @override
  String get gridThemePagodaTitle => 'Pagoda';

  @override
  String get gridThemePagodaDescription => 'Temple cream, maroon and pagoda gold.';

  @override
  String get gridThemeJadeTitle => 'Jade';

  @override
  String get gridThemeJadeDescription => 'Jade green on cool white, with a seal.';

  @override
  String get gridThemeLacquerTitle => 'Lacquer';

  @override
  String get gridThemeLacquerDescription => 'Black lacquer, cinnabar and gold leaf.';

  @override
  String get gridThemeThadingyutTitle => 'Thadingyut';

  @override
  String get gridThemeThadingyutDescription => 'Lantern paper by day, indigo by night.';

  @override
  String get gridThemeThingyanTitle => 'Thingyan';

  @override
  String get gridThemeThingyanDescription => 'Splash blue and padauk yellow.';

  @override
  String get gridThemeBotanicalTitle => 'Botanical';

  @override
  String get gridThemeBotanicalDescription => 'Pressed-leaf greens on herbarium paper.';

  @override
  String get gridThemeMonsoonTitle => 'Monsoon';

  @override
  String get gridThemeMonsoonDescription => 'Rain-season slate with a rust accent.';

  @override
  String get gridThemeTidewaterTitle => 'Tidewater';

  @override
  String get gridThemeTidewaterDescription => 'Sea glass and deep teal.';

  @override
  String get gridThemeMorningPourTitle => 'Morning Pour';

  @override
  String get gridThemeMorningPourDescription => 'Coffee and cream for early risers.';

  @override
  String get gridThemeDeepFieldTitle => 'Deep Field';

  @override
  String get gridThemeDeepFieldDescription => 'Lavender dusk, or deep space at night.';

  @override
  String get gridThemeMoonlightTitle => 'Moonlight';

  @override
  String get gridThemeMoonlightDescription => 'Silver-blue and moon gold.';

  @override
  String get gridThemeNightChartTitle => 'Night Chart';

  @override
  String get gridThemeNightChartDescription => 'Violet ink and antique gold.';

  @override
  String settingsGridDefault(String description) {
    return 'Default · $description';
  }

  @override
  String get settingsCalendarStudioValue => 'Design and print';

  @override
  String get settingsShowInCalendar => 'Show in calendar';

  @override
  String get settingsDates => 'Dates';

  @override
  String get settingsUseDeviceTimezone => 'Use Device Timezone';

  @override
  String get settingsRefreshHolidayData => 'Refresh holiday data';

  @override
  String get settingsDebugBuildsOnly => 'Debug builds only.';

  @override
  String get settingsCustomColours => 'Custom colours…';

  @override
  String settingsThemePresetDefault(String name) {
    return '$name (default)';
  }

  @override
  String get settingsAppStyle => 'App style';

  @override
  String get settingsAppStyleAutomatic => 'Automatic';

  @override
  String get settingsAppStyleClear => 'Clear';

  @override
  String get settingsAppStyleMaterial => 'Material';

  @override
  String settingsAppStyleFooter(String style) {
    return 'Automatic uses Material on Android and Clear on iPhone, iPad, Mac and web (here: $style). Colours and content stay the same; bars, lists and controls change.';
  }

  @override
  String get settingsAppIcon => 'App Icon';

  @override
  String get settingsChooseAppIcon => 'Choose App Icon';

  @override
  String get settingsChooseAppIconSubtitle => 'Select your preferred launcher icon style.';

  @override
  String get settingsAppIconApplying => 'Please wait, applying app icon...';

  @override
  String get settingsAppIconUnsupported => 'App icon switching is not supported here.';

  @override
  String get settingsAppIconFailed => 'Failed to switch app icon.';

  @override
  String get settingsAppIconUpdated => 'App icon updated.';

  @override
  String get settingsAppIconCurrent => 'Current icon';

  @override
  String get settingsAppIconTapApply => 'Tap Apply to use this icon';

  @override
  String get settingsAppIconActive => 'Active';

  @override
  String get settingsAppIconCurrentShort => 'Current';

  @override
  String get settingsAppIconStandard => 'Standard icon';

  @override
  String get settingsAppIconAlternate => 'Alternate icon';

  @override
  String get appIconMoon => 'Dusk';

  @override
  String get appIconForest => 'Jade';

  @override
  String get appIconMinimalFlat => 'Paper';

  @override
  String get appIconPremiumDark => 'Midnight';

  @override
  String get appIconTraditionalMyanmar => 'Lacquer';

  @override
  String get languageZawgyi => 'Zawgyi';

  @override
  String get languageMon => 'Mon';

  @override
  String get languageShan => 'Shan';

  @override
  String get languageKaren => 'Karen';

  @override
  String get customColorsTitle => 'Custom colours';

  @override
  String get customColorsAccent => 'Accent';

  @override
  String get customColorsAccentFooter => 'Every other colour is made from this one, in light and dark.';

  @override
  String get customColorsMore => 'More colours…';

  @override
  String get customColorsPreview => 'Preview';

  @override
  String get customColorsAdvanced => 'Advanced';

  @override
  String get customColorsAdvancedFooter => 'Set any colour by hand. Choosing a new accent clears these.';

  @override
  String get customColorsReset => 'Reset to preset';

  @override
  String customColorsResetMessage(String preset) {
    return 'Your custom colours will be removed and $preset will be used again.';
  }

  @override
  String get customColorsPickTitle => 'Choose a colour';

  @override
  String get customColorPrimary => 'Primary';

  @override
  String get customColorOnPrimary => 'On primary';

  @override
  String get customColorSecondary => 'Secondary';

  @override
  String get customColorOnSecondary => 'On secondary';

  @override
  String get customColorTertiary => 'Tertiary';

  @override
  String get customColorOnTertiary => 'On tertiary';

  @override
  String get customColorError => 'Error';

  @override
  String get customColorOnError => 'On error';

  @override
  String get customColorSurface => 'Surface';

  @override
  String get customColorOnSurface => 'On surface';

  @override
  String get done => 'Done';

  @override
  String get widgetsStyle => 'Style';

  @override
  String get widgetsStyleFooter => 'New widgets start with this style. To change one widget, touch and hold it and choose Edit Widget (iPhone) or Reconfigure (Android).';

  @override
  String get widgetStyleApp => 'Follow app';

  @override
  String get widgetStyleAppDescription => 'The app\'s colours, light or dark with the system.';

  @override
  String get widgetStylePlain => 'Plain';

  @override
  String get widgetStylePlainDescription => 'Black and white, with red for holidays.';

  @override
  String get widgetsShow => 'Show on widgets';

  @override
  String get widgetsCountdown => 'Countdown counts to';

  @override
  String get widgetCountdownFullMoon => 'Next full moon';

  @override
  String get widgetCountdownNewMoon => 'Next new moon';

  @override
  String get widgetCountdownSabbath => 'Next Sabbath';

  @override
  String get widgetCountdownThingyan => 'Thingyan';

  @override
  String get widgetsOnScreen => 'On your home screen';

  @override
  String widgetsInstalled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count widgets',
      one: '1 widget',
      zero: 'None yet',
    );
    return '$_temp0';
  }

  @override
  String get widgetsInstalledTitle => 'Widgets added';

  @override
  String get widgetsRefresh => 'Refresh widgets';

  @override
  String get widgetsRefreshed => 'Widgets refreshed';

  @override
  String get widgetsHowToAdd => 'How to add a widget';

  @override
  String get widgetsHowToAddIos => 'Touch and hold an empty spot on the Home Screen, tap Edit, then Add Widget, and search for Myanmar Calendar. On the Lock Screen, touch and hold it and tap Customize.';

  @override
  String get widgetsHowToAddAndroid => 'Touch and hold an empty spot on the home screen, tap Widgets, and find Myanmar Calendar. Drag a widget to resize it.';

  @override
  String widgetsLanguageNote(String language) {
    return 'Widgets use the calendar language: $language.';
  }

  @override
  String get widgetsAddToHome => 'Add to home screen';

  @override
  String get widgetsAddToHomeFooter => 'Your launcher asks where to put it. You can resize it there.';

  @override
  String get widgetKindToday => 'Today';

  @override
  String get widgetKindMoon => 'Moon';

  @override
  String get widgetKindMonth => 'Month';

  @override
  String get widgetKindWeek => 'Week';

  @override
  String get widgetKindComingUp => 'Coming up';

  @override
  String get widgetKindAgenda => 'Agenda';

  @override
  String get widgetKindCountdown => 'Countdown';

  @override
  String get widgetKindAstrology => 'Astrology day';

  @override
  String get widgetKindYear => 'Myanmar year';

  @override
  String get holidayNameNewYear => 'New Year\'s Day';

  @override
  String get holidayAboutNewYear => 'The first day of the Gregorian year, a public holiday in Myanmar from 2018 to 2021 and again since 2025.';

  @override
  String get holidayNameIndependence => 'Independence Day';

  @override
  String get holidayAboutIndependence => 'Marks Myanmar\'s independence from British rule on 4 January 1948. Flags go up across the country, and many towns hold fairs and sports.';

  @override
  String get holidayNameUnion => 'Union Day';

  @override
  String get holidayAboutUnion => 'Commemorates the Panglong Agreement of 12 February 1947, when leaders of the Bamar, Shan, Kachin and Chin peoples agreed to form a union.';

  @override
  String get holidayNamePeasants => 'Peasants\' Day';

  @override
  String get holidayAboutPeasants => 'Honours the farmers who grow the country\'s food. It falls on 2 March.';

  @override
  String get holidayNameResistance => 'Resistance Day';

  @override
  String get holidayAboutResistance => 'Recalls the armed uprising against the Japanese occupation that began on 27 March 1945. It is also called Armed Forces Day.';

  @override
  String get holidayNameLabour => 'Labour Day';

  @override
  String get holidayAboutLabour => 'International Workers\' Day on 1 May, honouring working people.';

  @override
  String get holidayNameMartyrs => 'Martyrs\' Day';

  @override
  String get holidayAboutMartyrs => 'Remembers General Aung San and the cabinet members assassinated on 19 July 1947. Sirens sound at 10:37 am, the time of the attack.';

  @override
  String get holidayNameNationalDay => 'National Day';

  @override
  String get holidayAboutNationalDay => 'Commemorates the 1920 university students\' strike against the colonial education law, the start of the national movement. It falls on the 10th day of the waning moon of Tazaungmon.';

  @override
  String get holidayNameNewYearsEve => 'New Year\'s Eve';

  @override
  String get holidayAboutNewYearsEve => 'The last day of the Gregorian year. It was a public holiday from 2017 to 2021; since then it is a day off only in years the government adds it as a bridge day.';

  @override
  String get holidayNamePublicHoliday => 'Public holiday';

  @override
  String get holidayAboutPublicHoliday => 'An extra day off announced by the government, often to replace a holiday that fell on a weekend.';

  @override
  String get holidayNameTabaung => 'Full Moon of Tabaung';

  @override
  String get holidayAboutTabaung => 'The full moon of Tabaung, the last month of the Myanmar year. Pagoda festivals are held across the country, the best known at Shwedagon.';

  @override
  String get holidayNameBuddhaDay => 'Buddha Day';

  @override
  String get holidayAboutBuddhaDay => 'The full moon of Kason marks the Buddha\'s birth, enlightenment and passing. People pour water on the Bodhi trees at pagodas.';

  @override
  String get holidayNameLentStart => 'Start of Buddhist Lent';

  @override
  String get holidayAboutLentStart => 'The full moon of Waso begins the three-month Buddhist Lent. Monks stay in their monasteries, and many people keep extra precepts.';

  @override
  String get holidayNameThadingyut => 'Thadingyut';

  @override
  String get holidayAboutThadingyut => 'The full moon of Thadingyut ends the three-month Buddhist Lent. Homes and pagodas are lit with candles and lanterns for three nights, and younger people pay respects to parents, teachers and elders.';

  @override
  String get holidayNameTazaungdaing => 'Tazaungdaing';

  @override
  String get holidayAboutTazaungdaing => 'The full moon of Tazaungmon closes the robe-offering season. It is a festival of lights, with fire balloons in Taunggyi and overnight contests weaving monks\' robes.';

  @override
  String get holidayNameChristmas => 'Christmas';

  @override
  String get holidayAboutChristmas => 'Christians celebrate the birth of Jesus on 25 December.';

  @override
  String get holidayNameDiwali => 'Diwali';

  @override
  String get holidayAboutDiwali => 'The Hindu festival of lights, celebrated with oil lamps, sweets and prayers.';

  @override
  String get holidayNameEidAlAdha => 'Eid al-Adha';

  @override
  String get holidayAboutEidAlAdha => 'The Muslim festival of sacrifice, at the end of the Hajj pilgrimage. Its date follows the Islamic lunar calendar.';

  @override
  String get holidayNameGoodFriday => 'Good Friday';

  @override
  String get holidayAboutGoodFriday => 'Christians remember the crucifixion of Jesus on the Friday before Easter.';

  @override
  String get holidayNameEaster => 'Easter';

  @override
  String get holidayAboutEaster => 'Christians celebrate the resurrection of Jesus.';

  @override
  String get holidayNameEidAlFitr => 'Eid al-Fitr';

  @override
  String get holidayAboutEidAlFitr => 'The Muslim festival that ends the fasting month of Ramadan. Its date follows the Islamic lunar calendar.';

  @override
  String get holidayNameMahathamaya => 'Mahathamaya Day';

  @override
  String get holidayAboutMahathamaya => 'The full moon of Nayon recalls the Buddha teaching the Mahasamaya Sutta to a great gathering of devas.';

  @override
  String get holidayNameGarudhamma => 'Garudhamma Day';

  @override
  String get holidayAboutGarudhamma => 'The full moon of Tawthalin, one of the Buddhist observance days of Lent, kept with precepts and offerings at pagodas.';

  @override
  String get holidayNameMetta => 'Metta Day';

  @override
  String get holidayAboutMetta => 'The full moon of Wagaung, a day for practising loving-kindness.';

  @override
  String get holidayNameThingyan => 'Thingyan and Myanmar New Year';

  @override
  String get holidayAboutThingyan => 'The water festival that ends the Myanmar year: Akyo, Akya, Akyat and Atat, then New Year\'s Day. People splash water to wash away the old year, and offices stay closed through the festival and the days after New Year.';

  @override
  String get holidayNameKarenNewYear => 'Karen New Year';

  @override
  String get holidayAboutKarenNewYear => 'The Karen New Year, on the first day of the month of Pyatho, celebrated with traditional dances and music.';

  @override
  String get holidayNameChineseNewYear => 'Chinese New Year';

  @override
  String get holidayAboutChineseNewYear => 'The Lunar New Year, celebrated by Chinese communities with family reunions, lion dances and red envelopes.';

  @override
  String get holidayNameShanNewYear => 'Shan New Year';

  @override
  String get holidayAboutShanNewYear => 'The Shan New Year, on the first day of the waxing moon of Nadaw.';

  @override
  String get holidayNameTaungpyone => 'Taungpyone Festival';

  @override
  String get holidayAboutTaungpyone => 'The nat festival at Taungpyone near Mandalay, held in Wagaung for the two Taungpyone brother spirits.';

  @override
  String get holidayNameYadanagu => 'Yadanagu Festival';

  @override
  String get holidayAboutYadanagu => 'The nat festival at Yadanagu near Amarapura, held in Tawthalin for the mother of the Taungpyone brothers.';

  @override
  String get holidayNameMonNational => 'Mon National Day';

  @override
  String get holidayAboutMonNational => 'Falls the day after the full moon of Tabodwe and recalls the founding of Hanthawaddy (Bago).';

  @override
  String get holidayNameMothers => 'Mother\'s Day';

  @override
  String get holidayAboutMothers => 'A day to thank and honour mothers.';

  @override
  String get holidayNameFathers => 'Father\'s Day';

  @override
  String get holidayAboutFathers => 'A day to thank and honour fathers.';

  @override
  String get holidayNameAuthors => 'Authors\' Day';

  @override
  String get holidayAboutAuthors => 'Honours Myanmar writers and poets, with literary talks and book fairs.';

  @override
  String get holidayNameAungSanBirthday => 'General Aung San\'s Birthday';

  @override
  String get holidayAboutAungSanBirthday => 'General Aung San, the father of Myanmar\'s independence, was born on 13 February 1915. The day is also Children\'s Day.';

  @override
  String get holidayNameValentines => 'Valentine\'s Day';

  @override
  String get holidayAboutValentines => 'A day for sweethearts, on 14 February.';

  @override
  String get holidayNameAprilFools => 'April Fools\' Day';

  @override
  String get holidayAboutAprilFools => 'A day for practical jokes, on 1 April.';

  @override
  String get holidayNameEarth => 'Earth Day';

  @override
  String get holidayAboutEarth => 'A worldwide day for protecting the environment, on 22 April.';

  @override
  String get holidayNameRedCross => 'Red Cross Day';

  @override
  String get holidayAboutRedCross => 'World Red Cross Day, on 8 May, the birthday of its founder Henry Dunant.';

  @override
  String get holidayNameUnitedNations => 'United Nations Day';

  @override
  String get holidayAboutUnitedNations => 'Marks the founding of the United Nations on 24 October 1945.';

  @override
  String get holidayNameWorldTeachers => 'World Teachers\' Day';

  @override
  String get holidayAboutWorldTeachers => 'UNESCO\'s day for teachers, on 5 October.';

  @override
  String get holidayNameHalloween => 'Halloween';

  @override
  String get holidayAboutHalloween => 'An evening of costumes and treats, on 31 October.';

  @override
  String get holidaysSearchHint => 'Search holidays';

  @override
  String get holidaysFilterAll => 'All';

  @override
  String get holidaysFilterPublic => 'Public';

  @override
  String get holidaysFilterReligious => 'Religious';

  @override
  String get holidaysFilterCultural => 'Cultural';

  @override
  String get holidaysFilterAnniversary => 'Anniversaries';

  @override
  String get holidaysPublicHoliday => 'Public holiday';

  @override
  String get holidaysObservance => 'Observance';

  @override
  String get holidaysKindNational => 'National';

  @override
  String get holidaysKindReligious => 'Religious';

  @override
  String get holidaysKindCultural => 'Cultural';

  @override
  String get holidaysKindAnniversary => 'Anniversary';

  @override
  String get holidaysNextUp => 'Next holiday';

  @override
  String holidaysDaysOff(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days off',
      one: '1 day off',
    );
    return '$_temp0';
  }

  @override
  String holidaysDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String holidaysDaysShort(String count) {
    return '$count d';
  }

  @override
  String holidaysInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'in $count days',
      one: 'Tomorrow',
      zero: 'Today',
    );
    return '$_temp0';
  }

  @override
  String get holidaysNow => 'Now';

  @override
  String holidaysResults(int count, String year) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count holidays',
      one: '1 holiday',
      zero: 'No holidays',
    );
    return '$_temp0 in $year';
  }

  @override
  String holidaysNoResults(String year, String query) {
    return 'Nothing in $year matches “$query”.';
  }

  @override
  String get holidaysSearchAllYears => 'Search all years';

  @override
  String holidaysYearsRange(String from, String to) {
    return '$from to $to';
  }

  @override
  String get holidaysEarlier => 'Earlier this year';

  @override
  String get holidaysComingUp => 'Coming up';

  @override
  String get holidaysNextYear => 'Next';

  @override
  String get holidayGuideTitle => 'Good to know';

  @override
  String get holidayGuideHappens => 'What happens';

  @override
  String get holidayGuidePractical => 'Practical tips';

  @override
  String get holidayGuideEtiquette => 'Etiquette';

  @override
  String get holidayGuideWhere => 'Where to see it';

  @override
  String get holidaysOtherYears => 'Other years';

  @override
  String get holidaysOpenInCalendar => 'Open in calendar';

  @override
  String holidaysNotThisYear(String year) {
    return 'Not in $year';
  }

  @override
  String get holidaysViewsSubtitle => 'Every holiday of the year, with reminders';

  @override
  String holidaysViewsFooter(int count, String year) {
    return '$count public holidays in $year.';
  }

  @override
  String get viewsCalendarGroup => 'Calendar';

  @override
  String get viewsExploreGroup => 'Explore';

  @override
  String get holidayRemindMe => 'Remind me';

  @override
  String get holidayReminderEvening => 'The evening before, at 6 pm';

  @override
  String get holidayReminderMorning => 'On the day, at 8 am';

  @override
  String get holidayReminderBoth => 'The evening before and on the day';

  @override
  String get holidayRemindersTitle => 'Reminders';

  @override
  String get holidayRemindersWhen => 'When';

  @override
  String get holidayRemindersEveningOption => 'The evening before';

  @override
  String get holidayRemindersMorningOption => 'On the morning';

  @override
  String get holidayRemindersBothOption => 'Both';

  @override
  String get holidayRemindersFollow => 'Follow';

  @override
  String get holidayRemindersAllPublic => 'All public holidays';

  @override
  String holidayRemindersAllPublicSubtitle(int count, String year) {
    return '$count in $year';
  }

  @override
  String get holidayRemindersFooter => 'Reminders cover the next 60 days and refresh each time you open the app.';

  @override
  String get holidayRemindersIncluded => 'Included in all public holidays';

  @override
  String get holidayRemindersPermissionDenied => 'Notifications are off for Myanmar Calendar. Turn them on in your phone\'s Settings to get reminders.';

  @override
  String holidayReminderTomorrow(String holiday) {
    return 'Tomorrow: $holiday';
  }

  @override
  String holidayReminderToday(String holiday) {
    return 'Today: $holiday';
  }

  @override
  String get searchTitle => 'Search';

  @override
  String get searchPlaceholder => 'Dates, holidays, events, notes';

  @override
  String get searchHint => 'Try “13 Apr”, “Tabaung full moon” or “next Sabbath”, or a holiday, event or note.';

  @override
  String get searchDate => 'Date';

  @override
  String searchNoResults(String query) {
    return 'Nothing found for “$query”.';
  }

  @override
  String get goodDaysTitle => 'Good days';

  @override
  String get goodDaysViewsSubtitle => 'Days with good astrological marks';

  @override
  String goodDaysMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months',
      one: '1 month',
    );
    return '$_temp0';
  }

  @override
  String get goodDaysNone => 'No good days in this period.';

  @override
  String get goodDaysFooter => 'A good day has a good mark (Yatyaza, Amyeittasote or Thamaphyu) and none that calls for care, such as Pyathada or Thamanyo. For an important date, ask an astrologer too.';

  @override
  String get backupTitle => 'Backup and restore';

  @override
  String get backupSubtitle => 'Events, notes and reminders in one file';

  @override
  String get backupNow => 'Back up now';

  @override
  String get backupRestore => 'Restore from a backup';

  @override
  String get backupFooter => 'Saves your events, categories, notes, merit diary, people, custom holidays and holiday reminder choices in one file. Keep it somewhere safe, such as Google Drive or iCloud, to restore on a new phone. Calendar Studio projects have their own export.';

  @override
  String get backupIcs => 'Export events to other calendars';

  @override
  String get backupIcsFooter => 'Move events to and from Google Calendar, Apple Calendar and others with .ics files. Reminders and categories stay in this app.';

  @override
  String get backupRestoreTitle => 'Restore backup';

  @override
  String backupMadeOn(String date) {
    return 'Backed up on $date';
  }

  @override
  String get backupCustomHolidays => 'Custom holidays';

  @override
  String get backupMerge => 'Add to what\'s here';

  @override
  String get backupMergeSubtitle => 'Keeps everything here and skips what you already have';

  @override
  String get backupReplace => 'Replace everything';

  @override
  String get backupReplaceSubtitle => 'Deletes the events and notes here first';

  @override
  String get backupReplaceConfirm => 'Delete the events and notes here and restore the backup?';

  @override
  String get backupRestored => 'Backup restored';

  @override
  String get backupNotABackup => 'This file isn\'t a Myanmar Calendar backup.';

  @override
  String get backupNewer => 'This backup is from a newer version of the app. Update the app, then try again.';

  @override
  String get backupFailed => 'Something went wrong. Please try again.';

  @override
  String get whatsNewNotesTitle_250 => 'Day notes';

  @override
  String get whatsNewNotesBody_250 => 'Write a note on any day from the day sheet or day details. Days with a note get a dot, and Views › Notes lists them all.';

  @override
  String get whatsNewNotesAction_250 => 'Open notes';

  @override
  String get whatsNewSearchTitle_250 => 'Search everything';

  @override
  String get whatsNewSearchBody_250 => 'Search dates in English or Myanmar (13 Apr, Tabaung full moon, next Sabbath), plus holidays, events and notes.';

  @override
  String get whatsNewSearchAction_250 => 'Try search';

  @override
  String get whatsNewSabbathTitle_250 => 'Sabbath reminders';

  @override
  String get whatsNewSabbathBody_250 => 'Get a reminder the evening before or the morning of every Sabbath day. Turn it on in Holidays › Reminders.';

  @override
  String get whatsNewSabbathAction_250 => 'Set reminders';

  @override
  String get whatsNewGoodDaysTitle_250 => 'Good days';

  @override
  String get whatsNewGoodDaysBody_250 => 'Find the days with good astrological marks in the next months, by weekday if you like.';

  @override
  String get whatsNewGoodDaysAction_250 => 'See good days';

  @override
  String get whatsNewBirthTitle_250 => 'Birth date';

  @override
  String get whatsNewBirthBody_250 => 'Converter › Birth: your birth sign, Mahabote, exact age, and your next Myanmar birthday.';

  @override
  String get whatsNewBirthAction_250 => 'Open Converter';

  @override
  String get whatsNewBackupTitle_250 => 'Backup and restore';

  @override
  String get whatsNewBackupBody_250 => 'Keep your events and notes in one file and restore them on a new phone. Export events to Google or Apple Calendar too.';

  @override
  String get whatsNewBackupAction_250 => 'Back up now';

  @override
  String get dailySummary => 'Daily summary';

  @override
  String get dailySummarySubtitle => 'Each morning: the Myanmar date, holidays, Sabbath and the day\'s marks';

  @override
  String get dailySummaryTime => 'Time';

  @override
  String get dailySummaryFooter => 'Scheduled ten days ahead and refreshed each time you open the app.';

  @override
  String dailySummaryGood(String marks) {
    return 'Good: $marks';
  }

  @override
  String dailySummaryCaution(String marks) {
    return 'Take care: $marks';
  }

  @override
  String get dailySummaryPlain => 'No holidays or special marks today.';

  @override
  String get repeatMyanmarYearly => 'Yearly by Myanmar date';

  @override
  String get repeatMyanmarMonthly => 'Monthly by Myanmar date';

  @override
  String repeatMyanmarEvery(String day) {
    return 'Every $day';
  }

  @override
  String get eventsRepeatsMyanmarYearly => 'repeats yearly by Myanmar date';

  @override
  String get eventsRepeatsMyanmarMonthly => 'repeats monthly by Myanmar date';

  @override
  String get shareDayTitle => 'Share this day';

  @override
  String get shareDaySquare => 'Square';

  @override
  String get shareDayStory => 'Story';

  @override
  String get shareDayImage => 'Share image';

  @override
  String get shareDayText => 'Share as text';

  @override
  String get shareCardFooter => 'Myanmar Calendar';

  @override
  String get icsImport => 'Import from other calendars';

  @override
  String icsImportQuestion(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Import $count events?',
      one: 'Import 1 event?',
    );
    return '$_temp0';
  }

  @override
  String get icsImportConfirm => 'Import';

  @override
  String icsSimplified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count events repeat in ways this app can\'t follow and come in once.',
      one: '1 event repeats in a way this app can\'t follow and comes in once.',
    );
    return '$_temp0';
  }

  @override
  String icsSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cancelled or changed occurrences are left out.',
      one: '1 cancelled or changed occurrence is left out.',
    );
    return '$_temp0';
  }

  @override
  String icsImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Imported $count events',
      one: 'Imported 1 event',
      zero: 'Nothing new: those events are already here',
    );
    return '$_temp0';
  }

  @override
  String get icsNotACalendar => 'This file isn\'t a calendar (.ics) file.';

  @override
  String get icsNoEvents => 'There are no events in this file.';

  @override
  String get widgetKindNote => 'Today\'s note';

  @override
  String get widgetKindGoodDays => 'Good days';

  @override
  String get easyReading => 'Easy reading';

  @override
  String get easyReadingDescription => 'Larger text throughout the app, on top of your phone\'s text size.';

  @override
  String get whatsNewDailyTitle_260 => 'Daily summary';

  @override
  String get whatsNewDailyBody_260 => 'A morning notification with the Myanmar date, holidays, Sabbath and the day\'s marks. Turn it on in Holidays › Reminders.';

  @override
  String get whatsNewDailyAction_260 => 'Set it up';

  @override
  String get whatsNewMyanmarRepeatTitle_260 => 'Repeat by Myanmar date';

  @override
  String get whatsNewMyanmarRepeatBody_260 => 'Birthdays, anniversaries and Buddhist days can repeat yearly or monthly by the Myanmar date, such as every Tabaung full moon.';

  @override
  String get whatsNewMyanmarRepeatAction_260 => 'New event';

  @override
  String get whatsNewShareDayTitle_260 => 'Share a day as a picture';

  @override
  String get whatsNewShareDayBody_260 => 'Share any day as an image for Facebook or Viber, square or story size, from the day sheet or day details.';

  @override
  String get whatsNewShareDayAction_260 => 'Open Home';

  @override
  String get whatsNewTypedDatesTitle_260 => 'Type a date';

  @override
  String get whatsNewTypedDatesBody_260 => 'Every date picker now takes a typed date, in English or Myanmar: 13 Apr 2027, Tabaung full moon 1388.';

  @override
  String get whatsNewWidgetsTitle_260 => 'Two new widgets';

  @override
  String get whatsNewWidgetsBody_260 => 'Today\'s note and Good days, on your home screen.';

  @override
  String get whatsNewWidgetsAction_260 => 'Widget settings';

  @override
  String get whatsNewIcsImportTitle_260 => 'Import from other calendars';

  @override
  String get whatsNewIcsImportBody_260 => 'Bring events in from Google or Apple Calendar with an .ics file.';

  @override
  String get whatsNewIcsImportAction_260 => 'Import';

  @override
  String get whatsNewEasyReadingTitle_260 => 'Easy reading';

  @override
  String get whatsNewEasyReadingBody_260 => 'Larger text throughout the app, for anyone who finds it small.';

  @override
  String get whatsNewEasyReadingAction_260 => 'Turn it on';

  @override
  String get longWeekendsTitle => 'Long weekends';

  @override
  String longWeekendsTake(String days) {
    return 'Take $days off';
  }

  @override
  String get longWeekendsNoLeave => 'No leave needed';

  @override
  String longWeekendsDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString days off',
      one: '1 day off',
    );
    return '$_temp0';
  }

  @override
  String longWeekendsLeaveDays(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Up to $countString',
      one: '1 leave day',
    );
    return '$_temp0';
  }

  @override
  String get longWeekendsNone => 'No long weekends left this year.';

  @override
  String get longWeekendsFooter => 'Saturdays, Sundays and public holidays count as days off. Check your workplace\'s own days off.';

  @override
  String get meritTitle => 'Merit';

  @override
  String get meritDiaryTitle => 'Merit diary';

  @override
  String get meritViewsSubtitle => 'Donations, precepts and meditation';

  @override
  String get meritAdd => 'Add merit';

  @override
  String get meritKindDonation => 'Donation';

  @override
  String get meritKindPrecepts => 'Precepts';

  @override
  String get meritKindMeditation => 'Meditation';

  @override
  String get meritKindOther => 'Other';

  @override
  String get meritNoteHint => 'What did you do? (optional)';

  @override
  String get meritAmountKyats => 'Kyats (optional)';

  @override
  String get meritAmountMinutes => 'Minutes (optional)';

  @override
  String meritKyats(int amount) {
    final intl.NumberFormat amountNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$amountString Ks';
  }

  @override
  String meritMinutes(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString min';
  }

  @override
  String meritStreak(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Sabbaths in a row',
      one: '1 Sabbath in a row',
      zero: 'No Sabbath streak yet',
    );
    return '$_temp0';
  }

  @override
  String get meritStreakFooter => 'Sabbath days in a row on which you kept precepts or meditated.';

  @override
  String get meritThisYear => 'This year';

  @override
  String get meritEmpty => 'Nothing yet. Add merit from any day.';

  @override
  String get whatsNewLongWeekendsTitle_270 => 'Long weekends';

  @override
  String get whatsNewLongWeekendsBody_270 => 'See this year\'s long breaks, and the days of leave that make them longer: take one day off, get five.';

  @override
  String get whatsNewLongWeekendsAction_270 => 'See them';

  @override
  String get whatsNewMeritTitle_270 => 'Merit diary';

  @override
  String get whatsNewMeritBody_270 => 'Log donations, precepts and meditation on any day, and keep your Sabbath streak.';

  @override
  String get whatsNewMeritAction_270 => 'Open the diary';

  @override
  String get whatsNewShareEventsTitle_270 => 'Share an event';

  @override
  String get whatsNewShareEventsBody_270 => 'Share an event as a QR code, a link or an .ics file. Myanmar-date repeats come along.';

  @override
  String get whatsNewShareEventsAction_270 => 'Your events';

  @override
  String get whatsNewWidgetTicksTitle_270 => 'Tick events off on widgets';

  @override
  String get whatsNewWidgetTicksBody_270 => 'Tap the circle on the Agenda and Today widgets to mark an event done. The Today\'s note widget opens the note editor.';

  @override
  String get whatsNewWidgetTicksAction_270 => 'Widget settings';

  @override
  String get whatsNewWatchTitle_270 => 'On your watch';

  @override
  String get whatsNewWatchBody_270 => 'Myanmar dates, holidays and the moon on Apple Watch and Wear OS, with watch-face complications.';

  @override
  String get whatsNewLentTitle_280 => 'Buddhist Lent';

  @override
  String get whatsNewLentBody_280 => 'See which day of Lent it is, the Sabbath days left and the key days ahead, on Home and in Views › Buddhist Lent.';

  @override
  String get whatsNewLentAction_280 => 'Open Lent';

  @override
  String get whatsNewSkyTimesTitle_280 => 'Sun and moon times';

  @override
  String get whatsNewSkyTimesBody_280 => 'Pick your city to see sunrise, sunset, moonrise and moonset in day details, and dawn on Sabbath days. No location permission needed.';

  @override
  String get whatsNewSkyTimesAction_280 => 'Choose a city';

  @override
  String get whatsNewPeopleTitle_280 => 'People and birthdays';

  @override
  String get whatsNewPeopleBody_280 => 'Keep family and friends with their birth dates: ages, birth signs, and reminders for Western and Myanmar birthdays.';

  @override
  String get whatsNewPeopleAction_280 => 'Add someone';

  @override
  String get whatsNewAutoBackupTitle_280 => 'Automatic backups';

  @override
  String get whatsNewAutoBackupBody_280 => 'Pick a folder once, on your phone or in Google Drive or iCloud Drive, and a backup is saved there every week or month.';

  @override
  String get whatsNewAutoBackupAction_280 => 'Turn on';

  @override
  String get whatsNewNewIconsTitle_280 => 'A fresh look';

  @override
  String get whatsNewNewIconsBody_280 => 'New, clearer icons throughout the app, with a bolder icon for the tab you\'re on.';

  @override
  String get whatsNewYearPlannerTitle_290 => 'Print a year planner';

  @override
  String get whatsNewYearPlannerBody_290 => 'Print or save one page with all twelve months, full and new moons, public holidays and Sabbath days, from Views › Year View.';

  @override
  String get whatsNewYearPlannerAction_290 => 'Open Year View';

  @override
  String get whatsNewSabbathPracticeTitle_290 => 'Sabbath practice';

  @override
  String get whatsNewSabbathPracticeBody_290 => 'Keep the Five or Eight Precepts with a checklist, and meditate with a timer and bell. Both go into your merit diary.';

  @override
  String get whatsNewSabbathPracticeAction_290 => 'Start';

  @override
  String get whatsNewCountdownsTitle_290 => 'Countdowns';

  @override
  String get whatsNewCountdownsBody_290 => 'Pin a holiday, event or birthday to count the days to it on Home, and show it on the Countdown widget.';

  @override
  String get whatsNewCountdownsAction_290 => 'See countdowns';

  @override
  String get whatsNewWatchesTitle_290 => 'More on your watch';

  @override
  String get whatsNewWatchesBody_290 => 'Apple Watch and Wear OS now show the day of Lent, sunrise and birthdays. Wear OS gets birthdays and your city from your phone.';

  @override
  String get whatsNewDesktopTitle_290 => 'On your Mac and PC';

  @override
  String get whatsNewDesktopBody_290 => 'Myanmar Calendar now runs on macOS and Windows. Download it from the releases page on GitHub.';

  @override
  String get notesTitle => 'Notes';

  @override
  String get notesViewsSubtitle => 'What you wrote on each day';

  @override
  String get noteTitle => 'Note';

  @override
  String get noteAdd => 'Add a note';

  @override
  String get noteHint => 'Write anything for this day';

  @override
  String get noteDelete => 'Delete note';

  @override
  String get noteDeleteQuestion => 'Delete this note?';

  @override
  String get notesEmpty => 'No notes yet. Open any day and tap Add a note.';

  @override
  String get notesSearch => 'Search notes';

  @override
  String get notesNoMatches => 'No notes match your search.';

  @override
  String get sabbathReminderName => 'Sabbath day';

  @override
  String get holidayRemindersSabbath => 'Sabbath days';

  @override
  String get holidayRemindersSabbathSubtitle => 'Full moon, new moon and the 8th of each fortnight';

  @override
  String get sabbathRemindMe => 'Remind me of Sabbath days';

  @override
  String holidayReminderBodyPublic(String dates) {
    return 'Public holiday · $dates';
  }

  @override
  String get whatsNewTitle => 'What\'s new';

  @override
  String whatsNewBadge(String version) {
    return 'New in $version';
  }

  @override
  String whatsNewFromVersion(String version) {
    return 'From $version';
  }

  @override
  String whatsNewPageOf(int page, int count) {
    return '$page of $count';
  }

  @override
  String get whatsNewNext => 'Next';

  @override
  String get whatsNewDone => 'Done';

  @override
  String get whatsNewSeeAll => 'See all updates';

  @override
  String whatsNewThisUpdate(String version) {
    return 'Version $version · this update';
  }

  @override
  String whatsNewVersion(String version) {
    return 'Version $version';
  }

  @override
  String get whatsNewHolidaysTitle => 'Holidays';

  @override
  String get whatsNewHolidaysBody => 'Every holiday of the year in one place. Search in Myanmar or English, see what each day marks, and get a reminder the evening before.';

  @override
  String get whatsNewHolidaysAction => 'Explore holidays';

  @override
  String get whatsNewWidgetsTitle => 'New home-screen widgets';

  @override
  String get whatsNewWidgetsBody => 'Nine widgets in five styles, from today\'s date to a countdown to Thingyan. Tap any day to open it in the app.';

  @override
  String get whatsNewWidgetsAction => 'Widget settings';

  @override
  String get whatsNewThemesTitle => 'Calendar layouts and themes';

  @override
  String get whatsNewThemesBody => '22 layouts for the home calendar, with Almanac as the new default, and twelve themes from Pagoda to Deep Field.';

  @override
  String get whatsNewThemesAction => 'Choose a theme';

  @override
  String get whatsNewColorsTitle => 'Custom colours';

  @override
  String get whatsNewColorsBody => 'Pick one accent colour for the whole app, or fine-tune every colour in Advanced.';

  @override
  String get whatsNewColorsAction => 'Pick colours';

  @override
  String get whatsNewIconsTitle => 'App icons';

  @override
  String get whatsNewIconsBody => 'Choose from six app icons, including Moon, Forest and Traditional.';

  @override
  String get whatsNewIconsAction => 'Change icon';

  @override
  String get whatsNewNewIconsBody => 'The new Moon page icon, and ten designs to choose from, including Dawn, Thingyan and Pagoda.';

  @override
  String get whatsNewNewIconsTitle => 'A new app icon';

  @override
  String get whatsNewTimetablesAction => 'Add an event';

  @override
  String get whatsNewTimetablesBody => 'Repeat an event on chosen weekdays with a time for each day, or save one event on any set of dates.';

  @override
  String get whatsNewTimetablesTitle => 'Class timetables and several dates';

  @override
  String get whatsNewStudioTitle => 'Calendar Studio';

  @override
  String get whatsNewStudioBody => 'Design wall, desk and social calendars from presets, then export print-ready PDFs and images.';

  @override
  String get whatsNewStudioAction => 'Open Studio';

  @override
  String get whatsNewGuideTitle => 'Festivals explained';

  @override
  String get whatsNewGuideBody => 'Tap any holiday on the calendar to read what it marks. Each holiday page now has Good to know: what happens, practical tips, etiquette and where to see it.';

  @override
  String get whatsNewEnglishDatesTitle => 'Western dates in English';

  @override
  String get whatsNewEnglishDatesBody => 'Show Western months and numbers in English (October 2026) in the app and widgets, whatever the calendar language.';

  @override
  String get whatsNewEnglishDatesAction => 'Turn it on';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingContinue => 'Continue';

  @override
  String get onboardingSetUp => 'Set up the app';

  @override
  String get onboardingNotNow => 'Not now';

  @override
  String get onboardingStart => 'Start';

  @override
  String onboardingStep(int step, int count) {
    return 'Step $step of $count';
  }

  @override
  String get onboardingWelcomeTitle => 'Welcome to Myanmar Calendar';

  @override
  String get onboardingWelcomeBody => 'Myanmar and Western dates side by side, for every day of the year.';

  @override
  String get onboardingCalendarsTitle => 'Two calendars in one';

  @override
  String get onboardingCalendarsBody => 'Every day shows its Myanmar date, moon phase and Sabbath, with astrology one tap away.';

  @override
  String get onboardingHolidaysTitle => 'Never miss a holiday';

  @override
  String get onboardingHolidaysBody => 'Browse and search every holiday, add your own events, and get a reminder the evening before.';

  @override
  String get onboardingYoursTitle => 'Make it yours';

  @override
  String get onboardingYoursBody => 'Choose colours and calendar themes, add home-screen widgets, and design printable calendars in Calendar Studio.';

  @override
  String get onboardingLanguagesTitle => 'Choose your languages';

  @override
  String get onboardingAppLanguage => 'App language';

  @override
  String get onboardingCalendarLanguageFooter => 'Month names, holidays and moon phases use the calendar language.';

  @override
  String get onboardingLookTitle => 'Pick a look';

  @override
  String get onboardingThemeAutomatic => 'Automatic';

  @override
  String get onboardingThemeLight => 'Light';

  @override
  String get onboardingThemeDark => 'Dark';

  @override
  String get onboardingColour => 'Colour';

  @override
  String get onboardingColourFooter => 'More colours and calendar themes are in Settings › Appearance.';

  @override
  String get onboardingPrivacyTitle => 'Your calendar stays on your phone';

  @override
  String get onboardingPrivacyBody => 'Events and notes never leave your device. You can help improve the app by sharing anonymous data.';

  @override
  String get onboardingUsageStats => 'Usage statistics';

  @override
  String get onboardingUsageStatsSubtitle => 'Which screens are used, never what\'s on them';

  @override
  String get onboardingCrashReports => 'Crash reports';

  @override
  String get onboardingCrashReportsSubtitle => 'Sent only when the app crashes';

  @override
  String get onboardingPrivacyFooter => 'Change this any time in Settings › Privacy & Data.';

  @override
  String get onboardingNotificationsTitle => 'Reminders when they matter';

  @override
  String get onboardingEventReminders => 'Event reminders';

  @override
  String get onboardingEventRemindersSubtitle => 'At the time you choose for each event';

  @override
  String get onboardingHolidayReminders => 'Holiday reminders';

  @override
  String get onboardingHolidayRemindersSubtitle => 'The evening before holidays you follow';

  @override
  String get onboardingAllowNotifications => 'Allow notifications';

  @override
  String get onboardingDoneTitle => 'You\'re all set';

  @override
  String onboardingDoneToday(String date) {
    return 'Today is $date.';
  }

  @override
  String get onboardingWidgetTipTitle => 'Tip: add a widget';

  @override
  String get onboardingWidgetTipBody => 'See the Myanmar date on your home screen. Touch and hold an empty spot, then add Myanmar Calendar.';

  @override
  String get viewsMyanmarMonth => 'Myanmar Month';

  @override
  String get viewsMyanmarMonthSubtitle => 'The month by waxing and waning fortnight';

  @override
  String get viewsAgenda => 'Agenda';

  @override
  String get viewsAgendaSubtitle => 'Holidays, Sabbath, moon days and your events ahead';

  @override
  String get dayDetailsComingUp => 'Coming up';

  @override
  String get dayDetailsNagahleCompass => 'Dragon\'s head';

  @override
  String get dayDetailsNoAstrologicalDays => 'No special astrological days';

  @override
  String get repeatOn => 'On';

  @override
  String get repeatEveryWeek => 'Every week';

  @override
  String repeatEveryWeeks(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Every $countString weeks';
  }

  @override
  String get repeatEnds => 'Ends';

  @override
  String get repeatEndsOnDate => 'On a date';

  @override
  String get repeatEndsAfter => 'After';

  @override
  String repeatTimes(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString times';
  }

  @override
  String repeatUntil(String date) {
    return 'until $date';
  }

  @override
  String get repeatTimePerDay => 'A time for each day';

  @override
  String get repeatTimePerDayNote => 'Days with different times are saved as one weekly event per time.';

  @override
  String repeatEventsCreated(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString events created';
  }

  @override
  String get repeatPerDay => 'Per day';

  @override
  String get repeatSpecificDates => 'Specific dates';

  @override
  String get repeatChooseDates => 'Choose dates';

  @override
  String repeatDatesCount(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString dates';
  }

  @override
  String eventsRepeatsOnDates(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'on $countString dates';
  }

  @override
  String get eventsAddMoreDates => 'Add more dates';

  @override
  String get repeatDaily => 'Daily';

  @override
  String get repeatWeekly => 'Weekly';

  @override
  String get repeatMonthly => 'Monthly';

  @override
  String get repeatYearly => 'Yearly';

  @override
  String get appIconDawn => 'Dawn';

  @override
  String get appIconThingyan => 'Thingyan';

  @override
  String get appIconPagoda => 'Pagoda';

  @override
  String get appIconClassic => 'Classic';

  @override
  String get eventShareTitle => 'Share event';

  @override
  String get eventShareQrHint => 'Scan with a phone camera to add this event to Myanmar Calendar.';

  @override
  String get eventShareQrNoNotes => 'The QR code leaves out the notes. The link and the file have them.';

  @override
  String get eventShareTooLarge => 'This event is too long for a QR code. Share the link or a file instead.';

  @override
  String get eventShareLink => 'Share link';

  @override
  String get eventShareCopyLink => 'Copy link';

  @override
  String get eventShareLinkCopied => 'Link copied';

  @override
  String get eventShareFile => 'Share as calendar file (.ics)';

  @override
  String get eventShareFooter => 'The link opens in Myanmar Calendar. The file works in any calendar app. Reminders aren\'t shared.';

  @override
  String eventShareMessage(String title) {
    return 'Add \"$title\" to Myanmar Calendar:';
  }

  @override
  String get sharedEventTitle => 'Shared event';

  @override
  String get sharedEventAdd => 'Add to my calendar';

  @override
  String get sharedEventAdded => 'Added to your calendar';

  @override
  String get sharedEventFooter => 'Someone shared this event with you. Reminders aren\'t shared; add your own after.';

  @override
  String get sharedEventInvalid => 'Can\'t read this event';

  @override
  String get sharedEventInvalidMessage => 'The link may be cut short, or it\'s from a newer version of the app.';

  @override
  String get sharedEventFailed => 'Couldn\'t add the event';

  @override
  String get watchPreviousDay => 'Previous day';

  @override
  String get watchNextDay => 'Next day';

  @override
  String get watchSwipeHint => 'Swipe for other days';

  @override
  String get webStorageTemporary => 'This browser isn\'t keeping your data: anything you add is lost when you close this tab. Back up in Settings › Privacy & Data, or use another browser.';

  @override
  String get dismiss => 'Dismiss';

  @override
  String get lentTitle => 'Buddhist Lent';

  @override
  String get lentViewsSubtitle => 'Days, Sabbaths and full moons';

  @override
  String lentDayOf(String day, String total) {
    return 'Day $day of $total';
  }

  @override
  String get lentBeginsToday => 'Lent begins today';

  @override
  String get lentEndsToday => 'Lent ends today';

  @override
  String lentBeginsIn(String days) {
    return 'Lent begins in $days days';
  }

  @override
  String lentDaysLeft(String days) {
    return '$days days until Lent ends';
  }

  @override
  String get lentNextSabbath => 'Next Sabbath';

  @override
  String lentSabbathsLeft(String count) {
    return '$count Sabbaths left';
  }

  @override
  String get lentNextFullMoon => 'Next full moon';

  @override
  String get lentSabbaths => 'Sabbaths in Lent';

  @override
  String get lentSabbathsFooter => 'A tick means you logged precepts or meditation in the Merit diary.';

  @override
  String lentKept(String kept, String total) {
    return '$kept of $total kept';
  }

  @override
  String get lentFullMoons => 'Full moons';

  @override
  String get lentBegins => 'Lent begins';

  @override
  String get lentEnds => 'Lent ends';

  @override
  String get skyLocation => 'Location';

  @override
  String get skyLocationFooter => 'Sunrise, sunset and moon times are worked out on your device for this city. The app doesn\'t use GPS or your location.';

  @override
  String get skyLocationMyanmar => 'Myanmar';

  @override
  String get skyLocationAbroad => 'Abroad';

  @override
  String get skyLocationNotSet => 'Not set';

  @override
  String get skyTitle => 'Sun & moon';

  @override
  String get sunrise => 'Sunrise';

  @override
  String get sunset => 'Sunset';

  @override
  String get moonrise => 'Moonrise';

  @override
  String get moonset => 'Moonset';

  @override
  String get skyNoneToday => 'None today';

  @override
  String get preceptsUntilDawn => 'Precepts until dawn';

  @override
  String preceptsDawnOn(String date) {
    return 'Dawn on $date';
  }

  @override
  String dailySummarySun(String rise, String set) {
    return 'Sunrise $rise · Sunset $set';
  }

  @override
  String get peopleTitle => 'People';

  @override
  String get peopleViewsSubtitle => 'Birthdays, ages and birth signs';

  @override
  String get peopleEmpty => 'Add family and friends to keep their Western and Myanmar birthdays, ages and birth signs.';

  @override
  String get peopleAdd => 'Add person';

  @override
  String get personNew => 'New person';

  @override
  String get personEdit => 'Edit person';

  @override
  String get personRelation => 'Relation';

  @override
  String get personRelationHint => 'Mother, friend…';

  @override
  String get birthday => 'Birthday';

  @override
  String get personCelebratesWestern => 'Western';

  @override
  String get personCelebratesMyanmar => 'Myanmar';

  @override
  String get personCelebratesBoth => 'Both';

  @override
  String get personRemind => 'Remind me';

  @override
  String get personRemindFooter => 'A notification at 8 AM on each birthday it keeps.';

  @override
  String personTurns(String age) {
    return 'Turns $age';
  }

  @override
  String personAge(String age) {
    return '$age years old';
  }

  @override
  String personTurnsToday(String age) {
    return 'Turns $age today';
  }

  @override
  String personDeleteQuestion(String name) {
    return 'Delete $name?';
  }

  @override
  String birthdayOf(String name) {
    return '$name\'s birthday';
  }

  @override
  String myanmarBirthdayOf(String name) {
    return '$name\'s Myanmar birthday';
  }

  @override
  String get birthdays => 'Birthdays';

  @override
  String get autoBackupTitle => 'Back up automatically';

  @override
  String autoBackupFooter(String count) {
    return 'A backup goes to a folder you choose, such as Google Drive or iCloud Drive, when one is due: in the background once a day, or when you open the app. The newest $count are kept; files you saved yourself are left alone.';
  }

  @override
  String get autoBackupFolder => 'Folder';

  @override
  String get autoBackupChooseFolder => 'Choose folder';

  @override
  String get autoBackupWeekly => 'Weekly';

  @override
  String get autoBackupMonthly => 'Monthly';

  @override
  String get autoBackupLast => 'Last backup';

  @override
  String get autoBackupNever => 'Not yet';

  @override
  String get autoBackupFailed => 'Couldn\'t save to the folder. Choose it again.';

  @override
  String get autoBackupRestore => 'Restore from an automatic backup';

  @override
  String get autoBackupNone => 'No automatic backups in this folder yet.';

  @override
  String get autoBackupWeb => 'Automatic backups need the Android or iOS app. Here, use Back up now to download a file.';

  @override
  String get installApp => 'Install app';

  @override
  String get installAppSubtitle => 'Opens from your home screen and works offline';

  @override
  String get installIosTitle => 'Add to Home Screen';

  @override
  String get installIosStep1 => 'Tap the Share button in Safari\'s toolbar.';

  @override
  String get installIosStep2 => 'Choose Add to Home Screen, then Add.';

  @override
  String get installBanner => 'Install Myanmar Calendar on this device?';

  @override
  String get installBannerAction => 'Install';

  @override
  String get yearPlanner => 'Year planner';

  @override
  String get yearPlannerHint => 'One page with every month, public holidays, Sabbath days and full and new moons.';

  @override
  String get yearPlannerPortrait => 'Portrait';

  @override
  String get yearPlannerLandscape => 'Landscape';

  @override
  String get yearPlannerPrint => 'Print';

  @override
  String get yearPlannerPublicHolidays => 'Public holidays';

  @override
  String yearPlannerMyanmarYears(String years) {
    return 'Myanmar years $years';
  }

  @override
  String get yearPlannerFailed => 'Couldn\'t make the year planner. Try again.';

  @override
  String get sabbathPractice => 'Sabbath practice';

  @override
  String get sabbathPracticeSubtitle => 'Precepts and a meditation timer';

  @override
  String sabbathPracticeNextSabbath(String date) {
    return 'Not a Sabbath day. Next Sabbath: $date.';
  }

  @override
  String get preceptsFive => 'Five Precepts';

  @override
  String get preceptsEight => 'Eight Precepts';

  @override
  String get preceptsFooter => 'Tick each precept as you undertake it. Ticks are kept for today only.';

  @override
  String get preceptsLog => 'Log precepts kept';

  @override
  String get meritLogged => 'Logged in your Merit diary';

  @override
  String get meditationLength => 'Length';

  @override
  String get meditationInterval => 'Interval bell';

  @override
  String get meditationIntervalOff => 'Off';

  @override
  String get meditationStart => 'Start';

  @override
  String get meditationPause => 'Pause';

  @override
  String get meditationResume => 'Resume';

  @override
  String get meditationEnd => 'End';

  @override
  String get meditationAgain => 'Sit again';

  @override
  String meditationDone(String minutes) {
    return 'You sat for $minutes.';
  }

  @override
  String meditationLog(String minutes) {
    return 'Log $minutes of meditation';
  }

  @override
  String get meditationEndTitle => 'Meditation finished';

  @override
  String meditationEndBody(String minutes) {
    return 'Your $minutes sit has ended.';
  }

  @override
  String get meditationFooter => 'The screen stays on while the timer runs. If you leave the app, a notification rings at the end.';

  @override
  String get meditationFooterWeb => 'Keep this tab open: the bell rings here.';

  @override
  String get preceptKillingPali => 'Pāṇātipātā veramaṇī';

  @override
  String get preceptKilling => 'I undertake to abstain from killing living beings.';

  @override
  String get preceptStealingPali => 'Adinnādānā veramaṇī';

  @override
  String get preceptStealing => 'I undertake to abstain from taking what is not given.';

  @override
  String get preceptSexualMisconductPali => 'Kāmesu micchācārā veramaṇī';

  @override
  String get preceptSexualMisconduct => 'I undertake to abstain from sexual misconduct.';

  @override
  String get preceptChastityPali => 'Abrahmacariyā veramaṇī';

  @override
  String get preceptChastity => 'I undertake to abstain from all sexual activity.';

  @override
  String get preceptFalseSpeechPali => 'Musāvādā veramaṇī';

  @override
  String get preceptFalseSpeech => 'I undertake to abstain from false speech.';

  @override
  String get preceptIntoxicantsPali => 'Surāmeraya-majja-pamādaṭṭhānā veramaṇī';

  @override
  String get preceptIntoxicants => 'I undertake to abstain from intoxicating drinks and drugs that cause heedlessness.';

  @override
  String get preceptEatingAfterNoonPali => 'Vikālabhojanā veramaṇī';

  @override
  String get preceptEatingAfterNoon => 'I undertake to abstain from eating after noon.';

  @override
  String get preceptEntertainmentPali => 'Nacca-gīta-vādita-visūkadassana-mālā-gandha-vilepana-dhāraṇa-maṇḍana-vibhūsanaṭṭhānā veramaṇī';

  @override
  String get preceptEntertainment => 'I undertake to abstain from dancing, singing, music and shows, and from wearing garlands, perfumes and cosmetics.';

  @override
  String get preceptLuxuriousSeatsPali => 'Uccāsayana-mahāsayanā veramaṇī';

  @override
  String get preceptLuxuriousSeats => 'I undertake to abstain from high and luxurious seats and beds.';

  @override
  String get countdowns => 'Countdowns';

  @override
  String get countdownPin => 'Count down on Home';

  @override
  String get countdownPinSubtitle => 'Shows the days left on Home and in the Countdown widget';

  @override
  String get countdownsManage => 'Manage countdowns';

  @override
  String get countdownsEmpty => 'Nothing to count down to yet. Turn on “Count down on Home” on a holiday, an event or someone\'s page.';

  @override
  String get countdownPassed => 'Passed';

  @override
  String get countdownRemove => 'Remove';

  @override
  String get widgetCountdownPinned => 'Soonest pinned countdown';

  @override
  String get watchCityFromPhone => 'Same as phone';

  @override
  String watchCityFromPhoneNamed(String city) {
    return 'Same as phone ($city)';
  }
}
