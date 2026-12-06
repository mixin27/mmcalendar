# Ideas

Features suggested but not picked for a round yet. When one is picked, it moves into that round's file.

## Ask the calendar (AI)
Size M–L. Carried over from [round 3](round-3.md#4-ask-the-calendar-ai-on-hold).
- A search-page "Ask" box, behind a Remote Config flag (off by default, like Studio's AI).
- Firebase AI (Gemini), as Calendar Studio uses. The model reads the question, and the app answers with its own calendar code (date conversion, holidays, good days, long weekends, moon phases).
- Only calendar facts are sent, never the user's events, notes or merit entries.
- Open questions: what it should answer, whether it can read or create events, and whether the model or the app writes the answer.

## Show phone calendars
Size M.
- Read-only events from the phone's calendars (Google, Apple, Samsung) on the Myanmar month grid and in day details, with no import.
- Uses a device-calendar plugin. Needs the calendar permission on iOS and Android. Not available on web.
- Needs privacy policy, Data safety and App privacy updates: calendar events are read on the device and never leave it.
- Open questions: which calendars to show (a per-calendar toggle), and whether they appear in widgets and the watch payload.

## Myanmar history
Size M.
- Views › History: a timeline of the dynasties, from Early Pagan on, with each one's events.
- Day details: what happened on that date in Myanmar history.
- Uses `ChronicleService` and the 281 chronicle entries already in myanmar_calendar_dart, which the app doesn't use yet.
- Open questions: some entries have no Myanmar translation and need one, and whether "on this day" matches the Western or the Myanmar date.
