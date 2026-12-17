# Handle slow, empty and failed API responses

Repair the Books app so every API response gives the user a clear result and a way to recover.

1. From the lab root, select **06 · Classwork · Handle API responses**, choose Chrome and run it.
2. Predict and test Slow, Empty results, HTTP 503, Wrong JSON field type and Connection failure. Record your expected and actual results. If loading never ends, hot restart before trying another case.
3. Repair TODO 1 in `starter/lib/books_api.dart`: preserve the difference between an HTTP failure and empty success.
4. Repair TODO 2 in `starter/lib/books_cubit.dart`: finish loading on error, keep earlier books and allow retry.
5. Repair TODO 3 in `starter/lib/main.dart`: explain empty success.
6. Ask a partner to repeat the checks. After a failure, switch to Normal and retry without restarting.

Show the three edits, your observations, and one prediction or AI suggestion you verified. Show progress for slow loading, an empty message, an error with earlier data labeled, and successful retry.

From `starter/`:

```sh
flutter pub get
flutter run -d chrome -t lib/main.dart
```

Optional: try Timeout and rapid taps. Compare with the demo after your first attempt.
