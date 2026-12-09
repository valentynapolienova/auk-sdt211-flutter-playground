# Lecture 5 demo · Routes and motion

Open the playground root in VS Code. Choose a device, then launch **05 · Demo · Routes and motion**. Select **05 · Demo · URL routing** for the second entry point. Both use this independent project.

From this folder:

```sh
flutter pub get
flutter run -d chrome -t lib/main.dart
# Stop the first run, then:
flutter run -d chrome -t lib/router_main.dart
```

## Routes and motion

1. Open Campus film night and use Back. The list remains unsaved.
2. Reopen and tap Save and return. The existing list now shows Saved to your list.
3. Toggle Show details and inspect AnimatedSwitcher and its state-based key.
4. Resize the window. At 700 logical pixels the destination bar changes to a rail; this is the demo's chosen breakpoint.
5. Open Motion lab. Play once to warm it and again to record the panel build count. Enable Reuse the unchanged child and repeat.

The panel deliberately allocates and sorts 5,000 fixed strings in build. The reused child avoids repeating that work each tick. The counter is a teaching aid, not timing instrumentation. No speedup is assumed. A real app should also prepare data when it changes.

## URL routing

Open the event, refresh the browser at /#/events/film, then try /#/events/missing. Verify the fallback and All events. Check browser Back/Forward. The nested route supplies the list beneath the detail; go selects the configured destination stack. The demo uses local data and does not configure Android/iOS app links.

## Profile and verify

For a native device: `flutter run --profile -d DEVICE_ID -t lib/main.dart`, then use Flutter DevTools Performance. Replace DEVICE_ID with a real ID from `flutter devices`. A physical device is the useful mobile comparison target.

For Chrome: `flutter run -d chrome --profile -t lib/main.dart`, then use Chrome DevTools Performance. Do not look for the native Flutter frame chart in a web session.

Keep the device, workload and viewport fixed. Warm the interaction and compare three runs of each version. Use extra build/layout/paint tracing to diagnose, then disable it for the final timing comparison. Report actual observations, including no measurable difference.

`flutter analyze` and `flutter test` check the code, navigation outcomes, child reuse, reduced motion and direct-route fallbacks. They do not measure physical-device performance.
