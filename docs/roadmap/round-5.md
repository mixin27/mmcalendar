# Round 5 (release 2.9.0)

Picked after 2.8.0. Each feature is its own PR with English and Myanmar strings and tests, `scripts/test_all.sh` and `scripts/analyze_all.sh` passing, and a web check at 390 px in both languages where the feature shows on web. Native work also gets builds and a simulator or emulator run, and each PR lists what still needs a real device.

Ideas that weren't picked are in [ideas.md](ideas.md).

| # | Item | Size | Status |
|---|---|---|---|
| 1 | Year planner print | S | In review |
| 2 | Sabbath practice | S–M | Planned |
| 3 | Countdowns | S–M | Planned |
| 4 | More on the watches | M | Planned |
| 5 | Desktop apps (macOS and Windows) | M | Planned |

---

## 1. Year planner print (S)
- **Where:** a Print/Share action in the AppBar of `packages/features/views/lib/src/presentation/pages/year_view_page.dart`.
- **Pages:** one page, A4 or Letter, in portrait or landscape. It shows 12 mini months with Myanmar months, full and new moons, public holidays, Sabbath days, and a holiday list at the bottom. It follows the calendar language and the "English for Western Dates" setting.
- **How it's built:**
  - A new `YearPlannerSheet` widget is rendered offscreen to a PNG at 200–300 dpi with the method in `CalendarStudioRasterRenderer.renderPage` (`packages/features/calendar_studio/lib/src/services/calendar_studio_raster_renderer.dart`).
  - The PNG goes into a one-page `pw.Document`, like `_buildPdf` in `calendar_studio_export_service.dart`.
  - Myanmar text stays sharp because the whole page is an image.
- **Save, share and print:**
  - Move the export delivery out of `apps/myanmar_calendar/lib/config/calendar_studio_configuration.dart:181` (`_StudioExportDelivery`) into `shared_core` as `ExportDelivery`. It uses `FilePicker.saveFile`, `SharePlus` and `Printing.layoutPdf`.
  - Register it in DI, so `views` and Studio use the same delivery.
  - Add `pdf` and `printing` to `views`, and check `tool/check_dependency_boundaries.dart`.
- **Tests:**
  - A widget test of `YearPlannerSheet` in a 2027 layout, covering the holidays and the Sabbath marks.
  - A test that the PDF has one page of the right size.

## 2. Sabbath practice (S–M)
- **Entry points:**
  - A "Sabbath practice" row in day details on Sabbath days (`day_details_content.dart:83`, next to `SabbathReminderGroup`) and in the Home sheet.
  - A Views entry with route `RoutePaths.sabbathPractice`, next to Merit diary in `views_selector_page.dart` and `router.dart`.
- **Precepts:**
  - A checklist of the Five Precepts, plus an Eight Precepts option, in English and Myanmar (Pali names with meanings).
  - Today's ticks are kept in SharedPreferences by date, not in a new table.
  - "Kept the precepts today" logs `MeritKind.precepts` through `meritRepository?.add(...)` (`packages/features/notes/lib/src/merit/merit_repository.dart`), which keeps the Sabbath streak going.
- **Meditation timer:**
  - Durations of 5, 10, 15, 20, 30 or 45 minutes, or a custom one, with an optional interval bell.
  - A bell sounds at the start and the end.
  - When it finishes: "Log 20 min of meditation" → `MeritKind.meditation, amount: minutes`.
  - The screen stays on while the timer runs (new dependency `wakelock_plus`).
  - The bell needs `audioplayers` and a bundled bell sound (generated with no licence issue, in `assets/sounds/`).
  - **Background:** when the timer starts, a local notification is scheduled for the end time, so the bell still rings if the app is in the background. It uses the `HolidayReminders` channel with a new id slot (`packages/features/holidays/lib/src/reminders/holiday_reminders.dart`), and is cancelled if the timer is stopped.
  - **Web:** the timer and bell work while the tab is open, with no notification.
- **Tests:**
  - The timer's state logic, with a fake clock.
  - Logging to a fake merit repository.
  - A widget test of the precepts checklist in both languages.

## 3. Countdowns (S–M)
A Countdown home-screen widget already exists on iOS and Android, with fixed targets: full moon, new moon, Sabbath and Thingyan. This PR adds pins.
- **Pins:**
  - A "Count down" action on a holiday's details, an event's details and a person's page.
  - Pins are stored in a new drift table `countdown_pins` (kind: holiday, event or birthday; ref id; created). This is a schema 10→11 migration, and pins are included in backups (`app_backup.dart`).
  - **Next date:**
    - holiday: `HolidayYears.find(id, year)`, or `year + 1` once it has passed
    - event: the first occurrence from `EventMarkersPort.watchEventMarkers`
    - birthday: `Person.nextBirthday(today)`
  - A pin whose source was deleted is dropped.
- **Home:** a Countdowns card in `home_day_sheet.dart` before `_UpcomingGroup`, and in `DayDetailsContent` on wide layouts. Each row reads, for example, "Thingyan · in 42 days", and there's a link to manage pins.
- **Widget:**
  - A `CountdownPinsPort` in `shared_core`, because `home_widgets` may not depend on `notes`. It follows the `DayNotesPort` pattern.
  - `WidgetPayloadBuilder` writes `pins: [{id, d, k, n}]`.
  - The `CountdownTarget` choices gain "Pinned".
  - **Android:** `ExtraWidgets.kt`, `WidgetConfigActivity.kt`, `WidgetPayload.kt` and `WidgetStyle.kt` get a pin option per widget.
  - **iOS:** an `AppEntity` query for the pins in `WidgetIntents.swift`, so each widget can pick a pin. `ExtraWidgets.swift` and `WidgetShared/WidgetPayload.swift` change too.
  - `WidgetSync` rewrites the payload whenever pins change.
- **Tests:**
  - Next-date rules for each kind, including the passed-holiday rollover and deleted sources.
  - The payload `pins`.
  - Migration and backup round-trips.

## 4. More on the watches (M)
- **Apple Watch:**
  - The payload already has `lt` (Lent) and `sun` (sunrise/sunset). Show both in `DayPageView` (`ios/MyanmarCalendarWatch/WatchViews.swift`) and as a `LineComplication` option.
  - Add a `bd` key per day (birthdays: name and age) to `WidgetPayloadBuilder`, through a new `BirthdaysPort` in `shared_core`. Show birthdays in the day pages and in Coming up.
- **Wear OS:**
  - **City:** a city setting in `apps/myanmar_calendar_wear/lib/settings/watch_settings.dart` (a `SkyCity` list, the same `StorageKeys.skyCity` id). `WatchPayloadWriter` passes `city:` to `buildSlim`.
  - **Phone → watch sync** (new):
    - The phone app sends the next 90 days of birthdays and its city to the Wear app through the Wearable Data Layer.
    - It uses a small Kotlin `DataClient.putDataItem` on the phone side behind a MethodChannel. It runs when people or the city change, and on the daily widget refresh.
    - On the watch, a `WearableListenerService` saves the data to SharedPreferences. `WatchPayloadWriter` merges it into the payload.
    - Both apps share the package name and signing, which the Data Layer requires.
  - **UI:** Lent and sun lines and birthdays in `day_page.dart` and `coming_up_page.dart`, plus Lent day and sunrise on the Tile (`CalendarTileService.kt`). `WatchPayload.kt` parses `lt`, `sun` and `bd`.
- **Tests:**
  - Payload tests for `bd` and `sun` on the slim payload.
  - Wear widget tests for the new lines.
  - Kotlin unit tests for the Data Layer payload encoding.
- **Checks:**
  - Screenshots on the watchOS simulator and on the Wear OS emulator.
  - Data Layer sync between a phone emulator and the paired Wear emulator.
  - A real watch pairing is listed as still to check.

## 5. Desktop apps, macOS and Windows (M)
- **Platforms:**
  - `macos/` exists. `flutter create --platforms=windows` adds `windows/`.
  - The app id, name, icons and window title are set on both. The minimum window size is about 400×700, and the default is 1200×800.
- **Plugin guards:** a `Platforms.isMobile` helper in `shared_core`. It's used where only `kIsWeb` is checked today:
  - `apps/myanmar_calendar/lib/main.dart:138`: Workmanager
  - `app.dart:84`: HomeWidget launch and clicks
  - `di_setup.dart:59`: the app-icon port becomes a no-op off mobile
  - `remote_config_app_update_port.dart:178`: a check for the desktop fallback
- **Firebase:**
  - macOS uses the existing options.
  - On Windows, Firebase is skipped: no analytics, crash reports or Studio AI. Settings › Privacy hides those toggles, and the privacy policy notes it.
  - `firebase_options.dart` no longer throws on Windows.
- **Features left out on desktop:** widgets, auto backup (manual backup stays) and app icons. They are hidden, as on web.
- **Layout:** the existing NavigationRail (`app_shell.dart`, 600/1200 breakpoints) and side-pane day details. A check at 1200 and 1600 px.
- **Distribution:**
  - A new `.github/workflows/desktop_release.yml` runs on `v*` tags.
  - **macOS:** a `.dmg` built on `macos-latest`. It's notarized if Developer ID secrets are set; otherwise it's unsigned and the README explains how to open it.
  - **Windows:** a `.zip` built on `windows-latest`. It's unsigned at first (SmartScreen warning noted).
  - Both are attached to the GitHub release.
  - Your part: the Developer ID certificate and notarization secrets, if you want a signed macOS build.
- **Checks:**
  - `flutter build macos` and a run of the app here, covering Home, an event with a notification, Studio export, backup and restore.
  - A Windows build in CI. A real Windows run is listed as still to check.

## Then: release 2.9.0
- CHANGELOG
- What's new cards (`_290`)
- store text, including the full descriptions
- phone build 290 and Wear 1000290
- tag `v2.9.0`, which deploys the web app and the desktop builds
- a GitHub release with the APKs and desktop files

## Verification
- **Every PR:** `scripts/test_all.sh`, `scripts/analyze_all.sh`, and the Quality Gate passing on the PR.
- **Year planner:** a PDF exported from a local web build and on the iOS simulator, opened and checked for 2027.
- **Sabbath practice:** a timer run on the iOS simulator and the Android emulator, with the bell ringing in the background via the notification. The Merit diary shows the entry.
- **Countdowns:** a pinned holiday, event and birthday on Home. The Countdown widget set to a pin on the iOS simulator and the Android emulator.
- **Watches:** watchOS simulator and Wear emulator screenshots, and the Data Layer sync from a phone emulator.
- **Desktop:** a macOS run here. The Windows build comes from CI.
