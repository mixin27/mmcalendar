import 'package:material_ui/material_ui.dart';
import 'package:shared_ui_kit/shared_ui_kit.dart';
import 'package:shared_core/shared_core.dart';
import 'package:shared_localizations/shared_localizations.dart';

/// Text looked up in the app language.
typedef WhatsNewText = String Function(AppLocalizations l10n);

/// One new feature: what it is, and where "Try it" goes.
class WhatsNewItem {
  const WhatsNewItem({
    required this.id,
    required this.icon,
    required this.color,
    required this.title,
    required this.body,
    this.action,
    this.route,
  });

  final String id;
  final AppIconData icon;
  final Color color;
  final WhatsNewText title;
  final WhatsNewText body;

  /// The button label; null for features with nowhere to go.
  final WhatsNewText? action;
  final String? route;
}

/// The features one version added.
class WhatsNewRelease {
  const WhatsNewRelease(this.version, this.items);

  final String version;
  final List<WhatsNewItem> items;
}

/// Every release with something to announce, newest first. Add a release
/// here with its strings in the ARB files when a version ships features.
const whatsNewReleases = <WhatsNewRelease>[
  WhatsNewRelease('2.9.0', [
    WhatsNewItem(
      id: 'yearPlanner',
      icon: AppIcons.print,
      color: Color(0xFF2F6FD6),
      title: _wnYearPlannerTitle,
      body: _wnYearPlannerBody,
      action: _wnYearPlannerAction,
      route: '${RoutePaths.views}/${RoutePaths.yearView}',
    ),
    WhatsNewItem(
      id: 'sabbathPractice',
      icon: AppIcons.meditation,
      color: Color(0xFFB7700B),
      title: _wnSabbathPracticeTitle,
      body: _wnSabbathPracticeBody,
      action: _wnSabbathPracticeAction,
      route: '${RoutePaths.views}/${RoutePaths.sabbathPractice}',
    ),
    WhatsNewItem(
      id: 'countdowns',
      icon: AppIcons.countdown,
      color: Color(0xFFE0457B),
      title: _wnCountdownsTitle,
      body: _wnCountdownsBody,
      action: _wnCountdownsAction,
      route: '${RoutePaths.home}/${RoutePaths.countdowns}',
    ),
    WhatsNewItem(
      id: 'watches',
      icon: AppIcons.watch,
      color: Color(0xFF16A3B0),
      title: _wnWatchesTitle,
      body: _wnWatchesBody,
    ),
    WhatsNewItem(
      id: 'desktop',
      icon: AppIcons.desktop,
      color: Color(0xFF4C5BD4),
      title: _wnDesktopTitle,
      body: _wnDesktopBody,
    ),
  ]),
  WhatsNewRelease('2.8.0', [
    WhatsNewItem(
      id: 'lent',
      icon: AppIcons.moon,
      color: Color(0xFFB7700B),
      title: _wnLentTitle,
      body: _wnLentBody,
      action: _wnLentAction,
      route: '${RoutePaths.views}/${RoutePaths.lent}',
    ),
    WhatsNewItem(
      id: 'skyTimes',
      icon: AppIcons.sunrise,
      color: Color(0xFFF08A1C),
      title: _wnSkyTimesTitle,
      body: _wnSkyTimesBody,
      action: _wnSkyTimesAction,
      route: '${RoutePaths.settings}/${RoutePaths.skyLocation}',
    ),
    WhatsNewItem(
      id: 'people',
      icon: AppIcons.cake,
      color: Color(0xFFE0457B),
      title: _wnPeopleTitle,
      body: _wnPeopleBody,
      action: _wnPeopleAction,
      route: '${RoutePaths.views}/${RoutePaths.people}',
    ),
    WhatsNewItem(
      id: 'autoBackup',
      icon: AppIcons.backup,
      color: Color(0xFF16A3B0),
      title: _wnAutoBackupTitle,
      body: _wnAutoBackupBody,
      action: _wnAutoBackupAction,
      route:
          '${RoutePaths.settings}/${RoutePaths.privacyAndData}/${RoutePaths.backup}',
    ),
    WhatsNewItem(
      id: 'newIcons',
      icon: AppIcons.sparkles,
      color: Color(0xFF4C5BD4),
      title: _wnNewIconsTitle,
      body: _wnNewIconsBody,
    ),
  ]),
  WhatsNewRelease('2.7.0', [
    WhatsNewItem(
      id: 'longWeekends',
      icon: AppIcons.holidayBreak,
      color: Color(0xFFF08A1C),
      title: _wnLongWeekendsTitle,
      body: _wnLongWeekendsBody,
      action: _wnLongWeekendsAction,
      route:
          '${RoutePaths.views}/${RoutePaths.holidays}/${RoutePaths.longWeekends}',
    ),
    WhatsNewItem(
      id: 'meritDiary',
      icon: AppIcons.donation,
      color: Color(0xFFC9A227),
      title: _wnMeritTitle,
      body: _wnMeritBody,
      action: _wnMeritAction,
      route: '${RoutePaths.views}/${RoutePaths.merit}',
    ),
    WhatsNewItem(
      id: 'shareEvents',
      icon: AppIcons.qrCode,
      color: Color(0xFF4C5BD4),
      title: _wnShareEventsTitle,
      body: _wnShareEventsBody,
      action: _wnShareEventsAction,
      route: RoutePaths.events,
    ),
    WhatsNewItem(
      id: 'widgetTicks',
      icon: AppIcons.taskDone,
      color: Color(0xFF16A3B0),
      title: _wnWidgetTicksTitle,
      body: _wnWidgetTicksBody,
      action: _wnWidgetTicksAction,
      route: '${RoutePaths.settings}/${RoutePaths.widgets}',
    ),
    WhatsNewItem(
      id: 'watch',
      icon: AppIcons.watch,
      color: Color(0xFF2B5598),
      title: _wnWatchTitle,
      body: _wnWatchBody,
    ),
  ]),
  WhatsNewRelease('2.6.0', [
    WhatsNewItem(
      id: 'dailySummary',
      icon: AppIcons.sunrise,
      color: Color(0xFFF08A1C),
      title: _wnDailyTitle,
      body: _wnDailyBody,
      action: _wnDailyAction,
      route: '${RoutePaths.views}/${RoutePaths.holidays}',
    ),
    WhatsNewItem(
      id: 'myanmarRepeats',
      icon: AppIcons.eventRepeat,
      color: Color(0xFF2F9E5B),
      title: _wnMyanmarRepeatTitle,
      body: _wnMyanmarRepeatBody,
      action: _wnMyanmarRepeatAction,
      route: '${RoutePaths.events}/${RoutePaths.createEvent}',
    ),
    WhatsNewItem(
      id: 'shareDay',
      icon: AppIcons.share,
      color: Color(0xFF4C5BD4),
      title: _wnShareDayTitle,
      body: _wnShareDayBody,
      action: _wnShareDayAction,
      route: RoutePaths.home,
    ),
    WhatsNewItem(
      id: 'typedDates',
      icon: AppIcons.keyboard,
      color: Color(0xFF8E6CEF),
      title: _wnTypedDatesTitle,
      body: _wnTypedDatesBody,
    ),
    WhatsNewItem(
      id: 'widgets260',
      icon: AppIcons.widgets,
      color: Color(0xFF16A3B0),
      title: _wnWidgetsTitle,
      body: _wnWidgetsBody,
      action: _wnWidgetsAction,
      route: '${RoutePaths.settings}/${RoutePaths.widgets}',
    ),
    WhatsNewItem(
      id: 'icsImport',
      icon: AppIcons.eventNote,
      color: Color(0xFFE0457B),
      title: _wnIcsImportTitle,
      body: _wnIcsImportBody,
      action: _wnIcsImportAction,
      route:
          '${RoutePaths.settings}/${RoutePaths.privacyAndData}/${RoutePaths.backup}',
    ),
    WhatsNewItem(
      id: 'easyReading',
      icon: AppIcons.textSize,
      color: Color(0xFF2B5598),
      title: _wnEasyReadingTitle,
      body: _wnEasyReadingBody,
      action: _wnEasyReadingAction,
      route: '${RoutePaths.settings}/${RoutePaths.displayPreferences}',
    ),
  ]),
  WhatsNewRelease('2.5.0', [
    WhatsNewItem(
      id: 'dayNotes',
      icon: AppIcons.note,
      color: Color(0xFFE0A21B),
      title: _wnNotesTitle,
      body: _wnNotesBody,
      action: _wnNotesAction,
      route: '${RoutePaths.views}/${RoutePaths.notes}',
    ),
    WhatsNewItem(
      id: 'search',
      icon: AppIcons.search,
      color: Color(0xFF4C5BD4),
      title: _wnSearchTitle,
      body: _wnSearchBody,
      action: _wnSearchAction,
      route: '${RoutePaths.home}/${RoutePaths.search}',
    ),
    WhatsNewItem(
      id: 'sabbathReminders',
      icon: AppIcons.meditation,
      color: Color(0xFF8E6CEF),
      title: _wnSabbathTitle,
      body: _wnSabbathBody,
      action: _wnSabbathAction,
      route: '${RoutePaths.views}/${RoutePaths.holidays}',
    ),
    WhatsNewItem(
      id: 'goodDays',
      icon: AppIcons.sparkles,
      color: Color(0xFF2F9E5B),
      title: _wnGoodDaysTitle,
      body: _wnGoodDaysBody,
      action: _wnGoodDaysAction,
      route: '${RoutePaths.views}/${RoutePaths.goodDays}',
    ),
    WhatsNewItem(
      id: 'birthTool',
      icon: AppIcons.cake,
      color: Color(0xFFE0457B),
      title: _wnBirthTitle,
      body: _wnBirthBody,
      action: _wnBirthAction,
      route: RoutePaths.converter,
    ),
    WhatsNewItem(
      id: 'backup',
      icon: AppIcons.cloudUpload,
      color: Color(0xFF16A3B0),
      title: _wnBackupTitle,
      body: _wnBackupBody,
      action: _wnBackupAction,
      route:
          '${RoutePaths.settings}/${RoutePaths.privacyAndData}/${RoutePaths.backup}',
    ),
  ]),
  WhatsNewRelease('2.4.0', [
    WhatsNewItem(
      id: 'holidayGuide',
      icon: AppIcons.book,
      color: Color(0xFFE5383B),
      title: _guideTitle,
      body: _guideBody,
      action: _holidaysAction,
      route: '${RoutePaths.views}/${RoutePaths.holidays}',
    ),
    WhatsNewItem(
      id: 'englishWesternDates',
      icon: AppIcons.translate,
      color: Color(0xFF2B5598),
      title: _englishDatesTitle,
      body: _englishDatesBody,
      action: _englishDatesAction,
      route: '${RoutePaths.settings}/${RoutePaths.displayPreferences}',
    ),
  ]),
  // Everything since 2.2.3, the biggest first.
  WhatsNewRelease('2.3.0', [
    WhatsNewItem(
      id: 'studio',
      icon: AppIcons.studio,
      color: Color(0xFFF08A1C),
      title: _studioTitle,
      body: _studioBody,
      action: _studioAction,
      route: RoutePaths.studio,
    ),
    WhatsNewItem(
      id: 'gridThemes',
      icon: AppIcons.palette,
      color: Color(0xFF8E6CEF),
      title: _themesTitle,
      body: _themesBody,
      action: _themesAction,
      route: '${RoutePaths.settings}/${RoutePaths.calendarGrid}',
    ),
    WhatsNewItem(
      id: 'timetables',
      icon: AppIcons.eventRepeat,
      color: Color(0xFF2F9E5B),
      title: _timetablesTitle,
      body: _timetablesBody,
      action: _timetablesAction,
      route: '${RoutePaths.events}/${RoutePaths.createEvent}',
    ),
    WhatsNewItem(
      id: 'holidays',
      icon: AppIcons.star,
      color: Color(0xFFE5383B),
      title: _holidaysTitle,
      body: _holidaysBody,
      action: _holidaysAction,
      route: '${RoutePaths.views}/${RoutePaths.holidays}',
    ),
    WhatsNewItem(
      id: 'widgets',
      icon: AppIcons.widgets,
      color: Color(0xFF16A3B0),
      title: _widgetsTitle,
      body: _widgetsBody,
      action: _widgetsAction,
      route: '${RoutePaths.settings}/${RoutePaths.widgets}',
    ),
    WhatsNewItem(
      id: 'customColors',
      icon: AppIcons.tune,
      color: Color(0xFF4C5BD4),
      title: _colorsTitle,
      body: _colorsBody,
      action: _colorsAction,
      route:
          '${RoutePaths.settings}/${RoutePaths.themeSettings}/${RoutePaths.customColors}',
    ),
    WhatsNewItem(
      id: 'newAppIcons',
      icon: AppIcons.apps,
      color: Color(0xFF2B5598),
      title: _newIconsTitle,
      body: _newIconsBody,
      action: _iconsAction,
      route: '${RoutePaths.settings}/${RoutePaths.themeSettings}',
    ),
  ]),
  WhatsNewRelease('2.2.1', [
    WhatsNewItem(
      id: 'appIcons',
      icon: AppIcons.apps,
      color: Color(0xFFE0457B),
      title: _iconsTitle,
      body: _iconsBody,
      action: _iconsAction,
      route: '${RoutePaths.settings}/${RoutePaths.themeSettings}',
    ),
  ]),
];

String _holidaysTitle(AppLocalizations l) => l.whatsNewHolidaysTitle;
String _holidaysBody(AppLocalizations l) => l.whatsNewHolidaysBody;
String _holidaysAction(AppLocalizations l) => l.whatsNewHolidaysAction;
String _widgetsTitle(AppLocalizations l) => l.whatsNewWidgetsTitle;
String _widgetsBody(AppLocalizations l) => l.whatsNewWidgetsBody;
String _widgetsAction(AppLocalizations l) => l.whatsNewWidgetsAction;
String _timetablesTitle(AppLocalizations l) => l.whatsNewTimetablesTitle;
String _timetablesBody(AppLocalizations l) => l.whatsNewTimetablesBody;
String _timetablesAction(AppLocalizations l) => l.whatsNewTimetablesAction;
String _themesTitle(AppLocalizations l) => l.whatsNewThemesTitle;
String _themesBody(AppLocalizations l) => l.whatsNewThemesBody;
String _themesAction(AppLocalizations l) => l.whatsNewThemesAction;
String _colorsTitle(AppLocalizations l) => l.whatsNewColorsTitle;
String _colorsBody(AppLocalizations l) => l.whatsNewColorsBody;
String _colorsAction(AppLocalizations l) => l.whatsNewColorsAction;
String _iconsTitle(AppLocalizations l) => l.whatsNewIconsTitle;
String _iconsBody(AppLocalizations l) => l.whatsNewIconsBody;
String _iconsAction(AppLocalizations l) => l.whatsNewIconsAction;
String _newIconsTitle(AppLocalizations l) => l.whatsNewNewIconsTitle;
String _newIconsBody(AppLocalizations l) => l.whatsNewNewIconsBody;
String _studioTitle(AppLocalizations l) => l.whatsNewStudioTitle;
String _studioBody(AppLocalizations l) => l.whatsNewStudioBody;
String _studioAction(AppLocalizations l) => l.whatsNewStudioAction;
String _guideTitle(AppLocalizations l) => l.whatsNewGuideTitle;
String _guideBody(AppLocalizations l) => l.whatsNewGuideBody;
String _englishDatesTitle(AppLocalizations l) => l.whatsNewEnglishDatesTitle;
String _englishDatesBody(AppLocalizations l) => l.whatsNewEnglishDatesBody;
String _englishDatesAction(AppLocalizations l) => l.whatsNewEnglishDatesAction;
String _wnNotesTitle(AppLocalizations l) => l.whatsNewNotesTitle_250;
String _wnNotesBody(AppLocalizations l) => l.whatsNewNotesBody_250;
String _wnNotesAction(AppLocalizations l) => l.whatsNewNotesAction_250;
String _wnSearchTitle(AppLocalizations l) => l.whatsNewSearchTitle_250;
String _wnSearchBody(AppLocalizations l) => l.whatsNewSearchBody_250;
String _wnSearchAction(AppLocalizations l) => l.whatsNewSearchAction_250;
String _wnSabbathTitle(AppLocalizations l) => l.whatsNewSabbathTitle_250;
String _wnSabbathBody(AppLocalizations l) => l.whatsNewSabbathBody_250;
String _wnSabbathAction(AppLocalizations l) => l.whatsNewSabbathAction_250;
String _wnGoodDaysTitle(AppLocalizations l) => l.whatsNewGoodDaysTitle_250;
String _wnGoodDaysBody(AppLocalizations l) => l.whatsNewGoodDaysBody_250;
String _wnGoodDaysAction(AppLocalizations l) => l.whatsNewGoodDaysAction_250;
String _wnBirthTitle(AppLocalizations l) => l.whatsNewBirthTitle_250;
String _wnBirthBody(AppLocalizations l) => l.whatsNewBirthBody_250;
String _wnBirthAction(AppLocalizations l) => l.whatsNewBirthAction_250;
String _wnBackupTitle(AppLocalizations l) => l.whatsNewBackupTitle_250;
String _wnBackupBody(AppLocalizations l) => l.whatsNewBackupBody_250;
String _wnBackupAction(AppLocalizations l) => l.whatsNewBackupAction_250;
String _wnDailyTitle(AppLocalizations l) => l.whatsNewDailyTitle_260;
String _wnDailyBody(AppLocalizations l) => l.whatsNewDailyBody_260;
String _wnDailyAction(AppLocalizations l) => l.whatsNewDailyAction_260;
String _wnMyanmarRepeatTitle(AppLocalizations l) =>
    l.whatsNewMyanmarRepeatTitle_260;
String _wnMyanmarRepeatBody(AppLocalizations l) =>
    l.whatsNewMyanmarRepeatBody_260;
String _wnMyanmarRepeatAction(AppLocalizations l) =>
    l.whatsNewMyanmarRepeatAction_260;
String _wnShareDayTitle(AppLocalizations l) => l.whatsNewShareDayTitle_260;
String _wnShareDayBody(AppLocalizations l) => l.whatsNewShareDayBody_260;
String _wnShareDayAction(AppLocalizations l) => l.whatsNewShareDayAction_260;
String _wnTypedDatesTitle(AppLocalizations l) => l.whatsNewTypedDatesTitle_260;
String _wnTypedDatesBody(AppLocalizations l) => l.whatsNewTypedDatesBody_260;
String _wnWidgetsTitle(AppLocalizations l) => l.whatsNewWidgetsTitle_260;
String _wnWidgetsBody(AppLocalizations l) => l.whatsNewWidgetsBody_260;
String _wnWidgetsAction(AppLocalizations l) => l.whatsNewWidgetsAction_260;
String _wnIcsImportTitle(AppLocalizations l) => l.whatsNewIcsImportTitle_260;
String _wnIcsImportBody(AppLocalizations l) => l.whatsNewIcsImportBody_260;
String _wnIcsImportAction(AppLocalizations l) => l.whatsNewIcsImportAction_260;
String _wnEasyReadingTitle(AppLocalizations l) =>
    l.whatsNewEasyReadingTitle_260;
String _wnEasyReadingBody(AppLocalizations l) => l.whatsNewEasyReadingBody_260;
String _wnEasyReadingAction(AppLocalizations l) =>
    l.whatsNewEasyReadingAction_260;
String _wnLongWeekendsTitle(AppLocalizations l) =>
    l.whatsNewLongWeekendsTitle_270;
String _wnLongWeekendsBody(AppLocalizations l) =>
    l.whatsNewLongWeekendsBody_270;
String _wnLongWeekendsAction(AppLocalizations l) =>
    l.whatsNewLongWeekendsAction_270;
String _wnMeritTitle(AppLocalizations l) => l.whatsNewMeritTitle_270;
String _wnMeritBody(AppLocalizations l) => l.whatsNewMeritBody_270;
String _wnMeritAction(AppLocalizations l) => l.whatsNewMeritAction_270;
String _wnShareEventsTitle(AppLocalizations l) =>
    l.whatsNewShareEventsTitle_270;
String _wnShareEventsBody(AppLocalizations l) => l.whatsNewShareEventsBody_270;
String _wnShareEventsAction(AppLocalizations l) =>
    l.whatsNewShareEventsAction_270;
String _wnWidgetTicksTitle(AppLocalizations l) =>
    l.whatsNewWidgetTicksTitle_270;
String _wnWidgetTicksBody(AppLocalizations l) => l.whatsNewWidgetTicksBody_270;
String _wnWidgetTicksAction(AppLocalizations l) =>
    l.whatsNewWidgetTicksAction_270;
String _wnWatchTitle(AppLocalizations l) => l.whatsNewWatchTitle_270;
String _wnWatchBody(AppLocalizations l) => l.whatsNewWatchBody_270;

String _wnLentTitle(AppLocalizations l) => l.whatsNewLentTitle_280;
String _wnLentBody(AppLocalizations l) => l.whatsNewLentBody_280;
String _wnLentAction(AppLocalizations l) => l.whatsNewLentAction_280;
String _wnSkyTimesTitle(AppLocalizations l) => l.whatsNewSkyTimesTitle_280;
String _wnSkyTimesBody(AppLocalizations l) => l.whatsNewSkyTimesBody_280;
String _wnSkyTimesAction(AppLocalizations l) => l.whatsNewSkyTimesAction_280;
String _wnPeopleTitle(AppLocalizations l) => l.whatsNewPeopleTitle_280;
String _wnPeopleBody(AppLocalizations l) => l.whatsNewPeopleBody_280;
String _wnPeopleAction(AppLocalizations l) => l.whatsNewPeopleAction_280;
String _wnAutoBackupTitle(AppLocalizations l) => l.whatsNewAutoBackupTitle_280;
String _wnAutoBackupBody(AppLocalizations l) => l.whatsNewAutoBackupBody_280;
String _wnAutoBackupAction(AppLocalizations l) =>
    l.whatsNewAutoBackupAction_280;
String _wnNewIconsTitle(AppLocalizations l) => l.whatsNewNewIconsTitle_280;
String _wnNewIconsBody(AppLocalizations l) => l.whatsNewNewIconsBody_280;

String _wnYearPlannerTitle(AppLocalizations l) =>
    l.whatsNewYearPlannerTitle_290;
String _wnYearPlannerBody(AppLocalizations l) => l.whatsNewYearPlannerBody_290;
String _wnYearPlannerAction(AppLocalizations l) =>
    l.whatsNewYearPlannerAction_290;
String _wnSabbathPracticeTitle(AppLocalizations l) =>
    l.whatsNewSabbathPracticeTitle_290;
String _wnSabbathPracticeBody(AppLocalizations l) =>
    l.whatsNewSabbathPracticeBody_290;
String _wnSabbathPracticeAction(AppLocalizations l) =>
    l.whatsNewSabbathPracticeAction_290;
String _wnCountdownsTitle(AppLocalizations l) => l.whatsNewCountdownsTitle_290;
String _wnCountdownsBody(AppLocalizations l) => l.whatsNewCountdownsBody_290;
String _wnCountdownsAction(AppLocalizations l) =>
    l.whatsNewCountdownsAction_290;
String _wnWatchesTitle(AppLocalizations l) => l.whatsNewWatchesTitle_290;
String _wnWatchesBody(AppLocalizations l) => l.whatsNewWatchesBody_290;
String _wnDesktopTitle(AppLocalizations l) => l.whatsNewDesktopTitle_290;
String _wnDesktopBody(AppLocalizations l) => l.whatsNewDesktopBody_290;
