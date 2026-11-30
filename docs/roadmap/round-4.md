# Round 4 (release 2.8.0)

Picked after 2.7.1. The web storage bug comes first, then the features in order, each its own PR with English and Myanmar strings and tests, `scripts/test_all.sh` and `scripts/analyze_all.sh` passing, and a web check at 390 px in both languages. Native work also gets builds and a simulator or emulator run.

Ideas that weren't picked are in [ideas.md](ideas.md).

| # | Item | Size | Status |
|---|---|---|---|
| 1 | Web storage fixes | M | Done (#99) |
| 2 | Buddhist Lent tracker | S | Done (#101) |
| 3 | Sunrise, sunset and moonrise | M | Done (#102) |
| 4 | People & birthdays | M | Done (#103) |
| 5 | Holiday calendar feed | S–M | Done (#105) |
| 6 | Auto backup | M | Done (#106) |
| 7 | Installable web app (PWA) | S | Done (#107) |

---

## 1. Web storage fixes (bug)

### What was found
On web, settings, events and Studio projects are all stored in the drift (SQLite) database. SharedPreferences only holds copies.

1. **The web database files are out of date.** `apps/myanmar_calendar/web/sqlite3.wasm` and `drift_worker.js` were committed once, on 2026-01-01 (drift 2.30, sqlite3 2.9). The app now uses drift 2.35.0 and sqlite3 3.5.2 (`pubspec.lock`). sqlite3 3.x changed the wasm interface:
   - The shipped wasm lacks `dart_sqlite3_create_function_v2` and `dart_sqlite3_commits`, and has the old `function_xFunc` imports.
   - In browsers where drift runs the database on the page itself rather than in the worker, the database can't open at all.
   - Nothing regenerates these files.
2. **Settings ignore every change after one error.** One failed load or save puts `SettingsBloc` into `SettingsError`, and every handler starts with `if (state is! SettingsLoaded) return;` (`settings_bloc.dart:91`, `:117`, `:144` and others). Every later change is ignored silently: "can't change prefs".
3. **Studio spins forever.** `CalendarStudioPage._load()` (`calendar_studio_page.dart:226`) awaits `projects.list()` with no try/catch, so any database error leaves the spinner up. `_StudioProjectStore._ensureMigrated` (`calendar_studio_configuration.dart:55`) caches a failed migration with `??=`, so it fails until the page is reloaded.
4. **Errors are invisible.** On web, `registerCrashHandlers` (`firebase_consent_bootstrap.dart:80`) passes errors to Crashlytics, which doesn't run on web, and reports them as handled. Release builds print nothing.
5. **Startup can hang.** `loadConsent` (`firebase_consent_bootstrap.dart:34`) reads the database with no timeout before `runApp`. If drift's worker check never answers, the page stays blank.
6. **Data stayed on the old domain.** Browser storage belongs to one domain, so everything people saved at `myanmarcalendar.kyawzayartun.com` is still there, not at `mmcalendar.…`.

### Fix
- **Regenerate the database files** from the matching releases, drift 2.35.0's `drift_worker.js` and sqlite3 3.5.2's `sqlite3.wasm`, downloaded from the GitHub release assets of simolus3/drift and simolus3/sqlite3.dart.
  - Add `scripts/web/update_drift_assets.sh`, which reads both versions from `pubspec.lock`, downloads the files and writes `web/drift_assets.lock`.
  - Add a Quality Gate step that fails when `drift_assets.lock` doesn't match `pubspec.lock`, so a dependency upgrade can't leave them behind again.
- **Settings:** a failed save keeps the `SettingsLoaded` state with the old value and shows a snackbar ("Couldn't save. Your browser may be blocking storage"). A failed load falls back to default settings in a loaded state, with a "Storage unavailable" flag. Bloc tests cover both.
- **Studio:** `_load()` gets try/catch with an error view and a Retry button. `_ensureMigrated` clears its cached future when it fails. The IndexedDB open gets an `onblocked` handler and is reset after a failure. A widget test covers a failing project store.
- **Errors and startup:**
  - On web, `registerCrashHandlers` prints errors to the console instead of reporting them as handled.
  - `loadConsent` gets a 3 s timeout, falling back to "off".
  - drift's `onResult` keeps the chosen storage mode. If it's in-memory only, a banner says "This browser can't keep your data. Use Backup to save it."
- **Fonts:** a missing export font comes back from Vercel's rewrite as HTML with a 200. `calendar_studio_export_font_download_web.dart` checks the content type, so the HTML isn't treated as a font.
- **Domain move:** `docs/architecture/web_app_deploy.md` notes that data stayed on the old domain. The 2.8.0 What's new note tells web users to open the old address, use Settings › Backup, and restore on the new one, if the old site still loads.

### Check
- In the browser pane, on a local `flutter build web`, in normal mode and with drift's page-thread fallback forced: change a setting, add an event and create a Studio project, then reload and confirm all three are still there.
- Repeat on the live domain after a manual deploy.
- Safari check is your part (no Safari in the pane).

## 2. Buddhist Lent tracker (S)
- **When it shows:** during Vassa, from the day after the Waso full moon to the Thadingyut full moon. The dates come from `myanmar_calendar_dart`, which also handles the second Waso in leap years.
- **Home card / day details:** "Lent day X of N", a progress bar, the next Sabbath, the Sabbaths left, and the coming key days (Dhammasakya, Thadingyut).
- **Views › Buddhist Lent:** each Sabbath in this year's Lent, with merit-diary ticks where the user logged merit (reuses the Merit diary).
- **Widget payload:** an optional Lent line on the Today widget.
- **As built:**
  - The card also shows on the Waso full moon itself ("Lent begins today", day 0). Day 1 is the next day, and the Thadingyut full moon is the last day (89 in 2023–2027).
  - The key days are Lent's four full moons (Waso, Wagaung, Tawthalin, Thadingyut).
  - The Lent page steps through years, and the medium and large Today widgets on Android and iOS show the Lent line.

## 3. Sunrise, sunset and moonrise (M)
- **Location:** the user picks a city in Settings › Location, from a bundled list of Myanmar cities and townships with coordinates, plus a few abroad (Bangkok, Singapore, Kuala Lumpur, Tokyo, Seoul). No GPS and no location permission, so the privacy policy stays true.
- **Calculation:** done on the device with NOAA sunrise equations and a moonrise algorithm, in a small pure-Dart helper in `shared_core`, tested against known tables.
- **Where it shows:**
  - day details: sunrise, sunset, moonrise and moonset, plus "Precepts until dawn: 5:52" on Sabbath days
  - the daily summary notification
  - the Today widget payload (optional line).
- **As built:**
  - 34 Myanmar cities and 5 abroad, each with a fixed UTC offset (none use daylight saving).
  - Day details shows Yangon until a city is picked, with the city's name in the group label and a row to change it.
  - The daily summary and the large Today widget add "Sunrise 6:37 · Sunset 5:51" only once a city is picked.
  - "Dawn" is civil dawn (sun 6° below the horizon), about 23 minutes before sunrise in Myanmar.
  - Checked against timeanddate.com: the sun is within 1 minute and the moon within 2.

## 4. People & birthdays (M)
- **`people` table:** name, Western birth date, optional birth time (for the Wednesday split), and relation. Included in backups.
- **Views › People:** a list with age, birth weekday sign and Mahabote (from the Birth tool's code), the next Western and Myanmar birthdays, and a countdown.
- **Reminders:** each person can have a Western-birthday reminder, a Myanmar-birthday reminder, or both. These reuse Myanmar-date repeats (2.6.0) and the reminder scheduling.
- **Calendar:** birthdays appear as markers on the grid and in day details.
- **As built:**
  - Birth time is "before or after noon", which is all the Wednesday sign needs.
  - Each person keeps the Western birthday, the Myanmar one or both, and a "Remind me" switch.
  - Reminders come at 8 AM on the day, for the next 60 days and at most 20 at once (iOS keeps 64 notifications in all). They're scheduled with the holiday reminders, and rescheduled whenever someone changes.
  - Birthdays show on the home grid and in the day sheet as all-day items without an event id, and in day details under the date.
  - Ages use the interface language's digits. On a Myanmar birthday the age counts Myanmar years.
  - The Birth tool's sign and age code moved from `converter` to `shared_core` so both use it.

## 5. Holiday calendar feed (S–M)
- **Generator:** a Dart tool, `packages/features/holidays/tool/build_ics.dart`, writes `.ics` files for this year and the next three. One feed holds public holidays only and the other holds all holidays plus Sabbath days, each in English and Myanmar. It uses `HolidayYears` and the existing `.ics` writer (event export, 2.5.0).
- **Site:**
  - The files go in `site/public/feeds/` through `site/scripts/sync-content.mjs`, so the site's `ignoreCommand` needs the holidays path.
  - A "Subscribe" page lists `webcal://` and Google Calendar "add by URL" links for each feed.
- **Refresh:** a CI check fails if the committed feeds are out of date with the holiday code.
- **As built:**
  - The feeds are committed in `docs/holiday-feeds/`, built by `HolidayFeed` in the holidays package.
  - `holiday_feeds_test.dart` regenerates them with `UPDATE_HOLIDAY_FEEDS=1`. Without the flag, it's the CI check: it fails when they're stale or end before next year.
  - The site's page is `/subscribe`, linked as "Holidays" in the header and footer.
  - Each feed carries stable event ids and a fixed timestamp, so re-downloads don't duplicate events.
  - The `.ics` helpers moved to `shared_core` (`Ics`), shared with the events export.
- **Between rounds:** Lucide, then Hugeicons, replaced Material icons (#104).

## 6. Auto backup (M)
- **Settings › Privacy & Data › Backup:** "Back up automatically", weekly or monthly, using the existing backup file format.
  - **Android:** the user picks a folder once through the Storage Access Framework, which can be a Google Drive folder. Workmanager writes the file there, keeping the last 5.
  - **iOS:** iCloud Drive, in the app's ubiquity container, which needs the iCloud capability and container id added in the Apple portal (your part). Written from a background app refresh, or on launch when overdue.
  - **Web:** not available. The page explains how to download a backup by hand.
- **Restore:** the existing restore, plus "Restore from the latest automatic backup" on first launch when one is found.
- **Privacy policy:** a line saying backups go only to the user's own storage.
- **As built:**
  - Both platforms have the person pick a folder once. On Android that's the Storage Access Framework (Google Drive works). On iOS it's the Files picker with a security-scoped bookmark (iCloud Drive or On My iPhone), so no iCloud container or Apple portal setup is needed.
  - The backup runs from the daily background task (Workmanager on Android, background app refresh on iOS), and also when the app opens or comes back to the front. The background task opens the database through drift's `shareAcrossIsolates`. The folder code is a local plugin (`packages/integrations/backup_folder`), so the background engine has it too.
  - The newest 5 automatic files are kept, named `myanmar-calendar-auto-YYYY-MM-DD-HHmm.mmcbackup`.
  - Restore lists them, newest first. A fresh install needs the folder picked again (or Restore from a backup), so there's no first-launch prompt.
  - The privacy policy now also covers people (#103) and the chosen city (#102).

## 7. Installable web app (PWA) (S)
- **Fix broken paths first.** `web/manifest.json` and `web/index.html` point to `/android-chrome-*.png`, `/apple-touch-icon.png` and `/favicon-*.png` at the root, but the files are in `web/icons/`. On Vercel those paths return `index.html`, so the install icons are broken today. Also:
  - Remove the leftover GitHub Pages redirect script from `index.html`.
  - Replace the Flutter-default blue `#0175C2` colours with the app's own.
- **Faster first load.** The web engine downloads all 37 fonts in `FontManifest.json`, most of them Calendar Studio fonts, before the app starts; on a slow connection that takes minutes. Studio's fonts will load the first time Studio opens instead. The Telegram script in `<head>` (`telegram-web-app.js`) will load with `defer` instead of blocking the page.
- **`web/manifest.json`:**
  - name, short_name, `id`, `start_url`, `scope`, `display: standalone`, theme and background colours
  - maskable 192 and 512 icons, generated from the Moon icon
  - screenshots and shortcuts (Today, Convert, Studio).
- **iOS home-screen support:** an Apple touch icon, status bar and splash meta tags in `web/index.html`.
- **In-app prompt:** an "Install app" button (Settings › About, and a one-time banner on web) using `beforeinstallprompt`. On iOS Safari it shows "Share → Add to Home Screen" steps instead.
- **Offline:** check that Flutter's service worker caches the app shell and works offline after a first visit. Ask the browser for persistent storage (`navigator.storage.persist()`) so the browser doesn't clear the database.
- **The site:** the "Open the web app" CTA mentions installing.
- **As built:**
  - This Flutter version's `flutter_service_worker.js` is a stub that unregisters itself, so the app has its own worker, `web/app_sw.js`. Pages and the app's code are network first (a deploy shows on the next load), other files come from the cache and refresh in the background. On a first visit the page tells the worker which files it already loaded (CanvasKit, fonts), so the app opens offline after one visit.
  - A custom `web/flutter_bootstrap.js` loads the app without Flutter's service worker settings.
  - Studio's 14 font families are assets loaded with `FontLoader` when Studio opens, not in `FontManifest.json` (20 families down to 6 at startup).
  - "Install app" is in Settings › General (web only), plus a one-time toast after 8 seconds (not inside Telegram). iOS Safari gets the Share → Add to Home Screen steps.
  - Not checked: Lighthouse (not available here) and Chrome's install prompt (the browser pane doesn't fire `beforeinstallprompt`); both are for a real Chrome after deploy.

## Then: release 2.8.0
CHANGELOG, What's new cards, store text, phone 280 and Wear 1000280, tag `v2.8.0`. The tag deploys the web app.
