# AUK SDT 211 · Flutter playground

Runnable lecture demos and short classwork experiments for **Mobile App Development with AI**. Each activity has its own starting point. You can open any week independently. Use your personal app repository for homework.

## Run your first activity

1. Install [Flutter](https://docs.flutter.dev/install) and the [Flutter extension for VS Code](https://marketplace.visualstudio.com/items?itemName=Dart-Code.flutter). These projects have been checked with Flutter **3.50.1** and Dart **3.14**.
2. Open the **repository root** in VS Code. Choose a device from the status bar or run **Flutter: Select Device** from the Command Palette. Chrome is the quickest way to start. Android emulators and iOS simulators are also available when their toolchains are installed.
3. Open **Run and Debug**, select **01 · Demo · First Flutter app**, then press **F5**. Tap **+** and watch the count change. For a different activity, stop the current session and choose its named target.

From a terminal at the repository root:

```sh
cd weeks/01-booking-limit/demo
flutter pub get
flutter run -d chrome
```

For a phone or emulator, run `flutter devices` and replace `chrome` with its device ID. If no device appears, run `flutter doctor` to see which part of the setup needs attention.

## Activities

| Lecture | Demo | Classwork |
| --- | --- | --- |
| 01 · Introduction, Setup & AI Workflow | [Run, edit and hot reload your first app](weeks/01-booking-limit/demo/) | [Can a three-seat event take four bookings?](weeks/01-booking-limit/classwork/) |
| 02 · Product Discovery & Design | — | [Find and fix the UI](weeks/02-product-design/classwork/) |
| 03 · Dart & Flutter Foundations | [Dart examples, layout and SVG assets](weeks/03-dart-flutter-foundations/demo/) | [Recreate a screen and fix its overflow](weeks/03-dart-flutter-foundations/classwork/) |
| 04 · State, Cubit & User Interaction | [Campus sign-in: state and ownership](weeks/04-state-cubit/demo/) | [Compare setState and Cubit](weeks/04-state-cubit/classwork/) |
| 05 · Routing, Animations & Performance | [Routes, URL routing and motion](weeks/05-routing-motion/demo/) | [Repair navigation and motion](weeks/05-routing-motion/classwork/) |
| 06 · API, JSON & Async | [Controlled responses and live Open Library request](weeks/06-api-async/demo/) | [Handle slow, empty and failed API responses](weeks/06-api-async/classwork/) |

To save your experiments on GitHub, fork this repo and clone your fork. Commit your changes there.
