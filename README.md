# Customer Directory

A Flutter app that lists customers from [dummyjson.com](https://dummyjson.com/docs/users), with
search, paging, details and offline support. It runs on Android, iOS and the web.

## Run it

You need Flutter 3.47 or later (Dart 3.13). No API key or sign-up.

```bash
flutter pub get
flutter run
```

Generated Freezed and JSON files are committed, so there is no build step. After changing a model,
event or state, regenerate them:

```bash
dart run build_runner build
```

Run the tests, or build an APK:

```bash
flutter test
flutter build apk --release
```

## What it does

| Requirement | How it works |
|---|---|
| Customer list | Photo, name, email and company |
| Paging | Loads 20 more when about five cards are left; one request at a time |
| Pull to refresh | The current cards stay until the new ones arrive |
| Search | Sent 400 ms after the last keystroke; a newer search cancels the older one |
| Details | Phone, address, company and job title; name and photo show at once |
| Loading, empty, error | Skeletons, a "no customers" message, and Retry on every failure that can be retried |
| Dark mode | Follows the system until you switch it; the choice is remembered |
| Offline | Shows the last loaded list, with the time it was saved |
| Tablet and web | From 840 px wide, the list and details sit side by side |

Beyond the brief, **Insights** charts customers by seniority, department, company and city. Tapping
a bar filters the list. If Insights fails to load, the list still works.

## State management: Bloc

I chose Bloc because the customer list has many triggers that overlap: typing, scrolling,
refreshing and filtering. Bloc models each one as an event, and an event transformer cancels
outdated searches without hand-written timers.

- **Bloc where events overlap:** `CustomerListBloc`.
- **Cubit where there is one action:** details, insights and theme.
- **Freezed** generates the models, events and states. Sealed states make the compiler check that
  the UI handles every case.

The code follows Clean Architecture, grouped by feature. [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)
explains the layers, the main decisions and where to find things.

## Assumptions

- **Search is by name only.** The API also matches email addresses ("com" returns everyone) and
  finds nothing for a full name ("emily johnson"). The app sends the first word, then matches the
  full text against names on the device.
- **Search results arrive in one reply** and are shown 20 at a time. Paging them on the server would
  give wrong counts, because some results are dropped on the device.
- **Only the needed fields are requested.** The API's full reply includes passwords, bank details
  and SSNs. They are never downloaded or saved.
- **Seniority comes from the job title:** starts with "Chief" is C-level, ends with "Manager" is
  Managers, anything else is Staff.

## Shortcuts and known limitations

- Search and customer details need a connection. Only the list and Insights work offline.
- The cache is JSON in `shared_preferences`. That suits about 200 customers, not thousands.
- Insights and filters load all customers in one request, which also only suits a small directory.
- The Figtree font is downloaded on first launch. Until then, or offline, the system font is used.
- Text is in English only.
- The release APK is signed with the debug key, so it can be installed but not published.

## With more time

- Search the saved customers when offline, and cache opened details.
- Move filtering, counting and name search to the server, given an API that supports them.
- Use a database such as Drift for the cache.
- Bundle the font, and add translations.
- Add integration tests on a device, screenshot tests, and a CI pipeline.
