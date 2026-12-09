# Classwork 5 · Repair navigation and motion

Open the repository root in VS Code. Choose a device, select **05 · Classwork · Repair navigation and motion**, and press F5.

Equivalent terminal commands from this directory:

```sh
cd starter
flutter pub get
flutter run -d chrome -t lib/main.dart
```

## Repair the return path

Open Campus film night and go Back. Reopen and use Save and return. Predict the list label for both paths. Find TODO 1 in lib/main.dart and make Save update the existing list. Back without Save should keep the previous state. Check the caller awaiting the result. Avoid adding another copy of the list.

## Reduce repeated work

Open Motion lab. Play once to warm the path and again to record the panel build count. Enable Reuse the unchanged child and repeat. Find TODO 2 in lib/motion_lab.dart. Change the enabled version so the summary can be reused between ticks. Preserve the movement and visible content. Compare both versions again.

## Show your evidence

Record predictions and observations for Back, Save, builds with reuse off and builds with reuse on. Ask a partner to repeat your checks. Show the two edited locations and explain which work still runs each frame. If you used AI, identify one suggestion you checked.

Build counts explain repeated work. To claim a timing improvement, compare profile traces: Flutter DevTools Performance for native, Chrome DevTools Performance for web. An inconclusive timing result is acceptable.

Optional: investigate why toggling Show details may update the text without an AnimatedSwitcher transition. Resize the app and inspect destination/state preservation.
