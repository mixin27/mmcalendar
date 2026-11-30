# Holiday calendar feeds

Subscribable `.ics` calendars of Myanmar holidays, published by the website at `/feeds/<file>` and listed on its Subscribe page (`/en/subscribe`, `/my/subscribe`).

| File | Holds |
| --- | --- |
| `myanmar-public-holidays-en.ics` / `-my.ics` | Days government offices close |
| `myanmar-holidays-and-sabbaths-en.ics` / `-my.ics` | Every holiday and observance the app shows, and Sabbath days |

Each file covers four years from the year it was generated (its `X-MMCALENDAR-YEARS` line).

## Regenerating

The files come from `HolidayFeed` in `packages/features/holidays/lib/src/feeds/holiday_feeds.dart`, using the same holiday data as the app. After changing holidays, or early each year, run:

```bash
cd packages/features/holidays
UPDATE_HOLIDAY_FEEDS=1 flutter test test/holiday_feeds_test.dart
```

The same test, run without the variable (as CI does), fails when a committed file no longer matches the holiday data, or when it ends before next year. Committing a change here redeploys the website (`site/vercel.json`'s `ignoreCommand` watches this folder).
