# Books API demo

From the lab root, use **06 · Demo · API response lab** or **06 · Demo · Live books API**.

From this directory:

```sh
flutter pub get
flutter run -d chrome -t lib/main.dart
# Stop that run before starting the live version.
flutter run -d chrome -t lib/live_main.dart
```

The controlled target has seven response scenarios. Select one and press Load books. After a failure, select Normal and press Retry. An empty success clears earlier books. A failed refresh keeps them with a warning. The timeout is eight seconds; its fixture completes after nine seconds.

The live target sends a GET to `https://openlibrary.org/search.json?title=frankenstein&limit=5&fields=key,title`. Inspect it in Chrome DevTools Network. Try browser Offline, then restore the connection and retry. The controlled target does not make network requests, so browser Offline has no effect on it.

Read `books_api.dart` for HTTP and model parsing, `books_cubit.dart` for state changes, and `main.dart` for rendering. The State owns and closes the Cubit and client. The app keeps only the first result page, in memory. Public API availability can vary.

Checks:

```sh
flutter analyze
flutter test
flutter build web
flutter build web -t lib/live_main.dart --output build/live-web
```

The test fixture `test/fixtures/open_library_search.json` is a successful response captured from the documented endpoint on 17 December 2026. Tests use that saved JSON, not a live request. For classroom repetition, use the controlled target. Open Library lists a default limit of one request per second, so avoid a class-wide burst of live requests. [API usage guidance](https://openlibrary.org/developers/api)
