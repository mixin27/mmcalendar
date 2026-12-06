class RoutePaths {
  // Main Routes
  static const String home = '/home';
  static const String views = '/views';
  static const String events = '/events';
  static const String converter = '/converter';
  static const String settings = '/settings';
  static const String welcome = '/welcome';
  static const String studio = '/studio';

  // Calendar Routes
  static const String dayDetails = 'day-details';
  static const String search = 'search';

  /// Search: dates, holidays, events and notes.
  static String searchPath() => '$home/$search';

  /// Day details for [date], inside Home.
  static String dayDetailsInHome(DateTime date) =>
      '$home/$dayDetails?date=${DateTime(date.year, date.month, date.day).toIso8601String()}';

  // Views Routes
  static const String yearView = 'year';
  static const String weekView = 'week';
  static const String myanmarMonthView = 'myanmar-month';
  static const String agendaView = 'agenda';
  static const String dayView = 'day';
  static const String notes = 'notes';
  static const String merit = 'merit';
  static const String goodDays = 'good-days';
  static const String lent = 'lent';
  static const String sabbathPractice = 'sabbath-practice';
  static const String holidays = 'holidays';
  static const String holidayDetail = ':id';
  static const String longWeekends = 'long-weekends';

  /// Countdowns: the pinned holidays, events and birthdays, inside Home.
  static const String countdowns = 'countdowns';
  static String countdownsPath() => '$home/$countdowns';

  /// A holiday inside Home (from the day sheet or day details).
  static const String homeHoliday = 'holiday/:id';

  static String holidaysPath() => '$views/$holidays';
  static String longWeekendsPath(int year) =>
      '$views/$holidays/$longWeekends?year=$year';
  static String holidayInViews(String id, int year) =>
      '$views/$holidays/${Uri.encodeComponent(id)}?year=$year';
  static String holidayInHome(String id, int year) =>
      '$home/holiday/${Uri.encodeComponent(id)}?year=$year';

  // Events sub-routes - NEW
  static const String createEvent = 'create';
  static const String editEvent = ':id';
  static const String eventDetail = ':id/detail';
  static const String eventCategories = 'categories';

  /// A shared event link's preview (`?e=` holds the event).
  static const String sharedEvent = 'shared';

  // Events full paths
  static String eventsCreate() => '$events/$createEvent';
  static String eventsEdit(int eventId) => '$events/$eventId';
  static String eventsDetail(int eventId) => '$events/$eventId/detail';
  static String eventsCategoriesPath() => '$events/$eventCategories';
  static String eventsShared(String data) =>
      '$events/$sharedEvent?e=${Uri.encodeQueryComponent(data)}';

  // Settings Routes
  static const String widgets = 'widgets';
  static const String privacyAndData = 'privacy-data';
  static const String backup = 'backup';
  static const String privacyPolicy = 'privacy-policy';
  static const String languageSettings = 'language';
  static const String themeSettings = 'theme';
  static const String calendarConfig = 'calendar-config';
  static const String displayPreferences = 'display-preferences';
  static const String skyLocation = 'location';
  static const String people = 'people';
  static const String calendarGrid = 'calendar-grid';
  static const String customColors = 'custom-colors';
  static const String appUpdate = 'app-update';
  static const String about = 'about';
  static const String whatsNew = 'whats-new';
  static String whatsNewPath() => '$settings/$about/$whatsNew';
}
