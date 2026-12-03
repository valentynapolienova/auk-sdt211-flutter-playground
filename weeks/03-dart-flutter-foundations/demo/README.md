# Lecture 3 · Dart & Flutter foundations

## 1. Predict the two lines

Read [book.dart](lib/book.dart) and the [console loop](bin/books.dart). One reader stopped on page 30 of *The Hobbit*. The other added *A Wizard of Earthsea* without opening it. Write down both lines you expect to see.

Open the repository root in VS Code, select **03 · Demo · Predict book progress** and press **F5**. Compare the Debug Console with your prediction. Give the second book a saved page of 7 and run again. What does omitting the page tell us that setting it to zero would lose? Restore the original entry. Try omitting its title, read the analyzer message, then restore the title.

### Inspect four Dart shortcuts

Select **03 · Demo · Dart language features**, press **F5**, and open [the example](bin/dart_features.dart). Read each expression aloud before checking the Debug Console.

| Expression | Try this |
| --- | --- |
| `var page = 30; page++;` | Predict the type. Try assigning a string and read the analyzer message. Undo that edit. |
| `final updated = original.resumeAt(page);` | Find the method on `Book`. Why does the original still show 30 when the new instance shows 31? |
| `unread.savedPage ?? 1` | Compare the number the reader opens with the saved value. Give the unread book page 7 and rerun. |
| `books.where((book) => book.hasStarted)` | Open the getter. Predict which titles remain. Compare with the collection `for` and `if` in the favorites example. |

**OOP in these files.** A class defines fields and behavior. A constructor creates an instance. `this.title` initializes a field from a named argument. `book.hasStarted` reads a computed property and `book.resumeAt(31)` calls a method. In Flutter, `BookSummary extends StatelessWidget` inherits the widget contract and `@override build` describes its contents. Nesting `Text` inside `Column` is composition.

## 2. Change one book, check two screens

Select **03 · Demo · Reading tracker**, choose a device and press **F5**. Read the list, then tap *The Hobbit*. Which values appear on both screens?

1. In [book.dart](lib/book.dart), change page 30 to 42. Predict which labels will change. Hot restart, then check the list, the detail screen and the unread book.
2. In [main.dart](lib/main.dart), trace the selected book from the list into the detail screen. Point to the widget both screens use and the expression that formats a missing page.
3. Sketch a book row on a 320-wide screen. Allow 16 on each side, 56 for a cover, two gaps of 12 and 40 for a page label. How much width is left for the title? Which child should wrap?

Terminal equivalents from the repository root:

```sh
cd weeks/03-dart-flutter-foundations/demo
flutter pub get
dart run bin/books.dart
dart run bin/dart_features.dart
flutter run -d chrome
```

## 3. Read the café layout

Choose **03 · Demo · Café widget tree** and press **F5**. From the repo root, the terminal equivalent is `cd weeks/02-product-design/classwork/starter`, then `flutter pub get` and `flutter run -d chrome`. Open **Review order**. Trace the photo and labels through the widgets.

| Widget | What to look for |
| --- | --- |
| Scaffold, AppBar | Find the page body and the title above it. |
| ListView | Reduce the window height and scroll to the last action. |
| Padding, SizedBox | Compare the margin inside the list’s edges with the gap between photo and text. |
| Row, Column | Identify the horizontal siblings and the vertically grouped labels. |
| Expanded | Find the text group inside the checkout row. Which siblings claim width first? |
| Center, ConstrainedBox | Widen the window. Which widget centers the menu and which limits its width? |

Open the café’s `pubspec.yaml`. Match its JPG under `flutter/assets` to the string passed to `Image.asset`.

## 4. Find a package and display the book graphic

**Live challenge.** The tracker has a small SVG book graphic. Find a Flutter package that can draw it on Android, iOS and web. On [pub.dev](https://pub.dev/), search **Flutter SVG** together. Check the publisher, platforms and asset-loading example. Our worked demo uses [flutter_svg](https://pub.dev/packages/flutter_svg).

**Starting point.** The current **03 · Demo · Reading tracker** shows the finished result. To follow the installation live, open a terminal at the repository root and make a second working copy at the course checkpoint. These commands leave your current working copy available for comparison.

```sh
git worktree add --detach ../sdt211-svg-start f92710bc
cd ../sdt211-svg-start/weeks/03-dart-flutter-foundations/demo
mkdir -p assets
git show main:weeks/03-dart-flutter-foundations/demo/assets/book.svg > assets/book.svg
flutter pub add flutter_svg
```

Use an up-to-date local `main` for the asset. In that second copy:

1. Open `pubspec.yaml`. Find the new package under `dependencies`. Under the **existing** top-level `flutter:` section, add `assets:` and indent `- assets/book.svg` one level deeper. The app now declares both the code it imports and the file to bundle.
2. In `lib/main.dart`, import `package:flutter_svg/flutter_svg.dart`. Replace the list tile’s leading icon with `SvgPicture.asset('assets/book.svg', width: 32, height: 40)`.
3. Run `flutter pub get`, `flutter analyze`, then `flutter run -d chrome`. Find the green book with a gold bookmark in both rows. Open Earthsea and verify it still says **Not started**.
4. Point to the file on disk, the line that bundles it and the widget that paints it. Predict what you would see if the widget requested a different filename.

Continue with [Classwork 3](../classwork/).
