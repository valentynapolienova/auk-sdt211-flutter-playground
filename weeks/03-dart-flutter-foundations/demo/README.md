# Lecture 3 · Dart & Flutter foundations

## 1. Predict the two lines

Read [book.dart](lib/book.dart) and the [console loop](bin/books.dart). One reader stopped on page 30 of *The Hobbit*. The other added *A Wizard of Earthsea* without opening it. Write down both lines you expect to see.

Open the repository root in VS Code, select **03 · Demo · Predict book progress** and press **F5**. Compare the Debug Console with your prediction. Give the second book a saved page of 7 and run again. What does omitting the page tell us that setting it to zero would lose? Restore the original entry. Try omitting its title, read the analyzer message, then restore the title.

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
flutter run -d chrome
```

## 3. Follow the café photo and format a total

Use a practice branch with your earlier work saved. Select **03 · Demo · Café dependencies** and press **F5**. This target opens the [Lecture 2 café](../../02-product-design/classwork/starter/). The edits below belong in that project.

1. From the menu photo, trace `Image.asset` through `lattePhoto` to the JPG and its entry under `flutter/assets`. Open **Review order** and sketch how the photo and text are grouped in checkout.
2. Open the café’s `pubspec.yaml` and `pubspec.lock`. Find `material_ui`, `flutter_test` and `intl`. Which does the app already declare directly? Which is for development? Which arrives through another package?
3. From the repository root, run the following. Compare the two files. What happened to the dependency kind and the resolved version of `intl`?

   ```sh
   cd weeks/02-product-design/classwork/starter
   flutter pub add intl
   git diff -- pubspec.yaml pubspec.lock
   ```

4. Import `package:intl/intl.dart` in `lib/checkout.dart`. Below `lattePrice`, define the formatter below. Find the **Total** row and pass `hryvnia.format(quantity * lattePrice)` to its price text widget. [NumberFormat.currency](https://pub.dev/documentation/intl/latest/intl/NumberFormat/NumberFormat.currency.html)

   ```dart
   final hryvnia = NumberFormat.currency(
     locale: 'uk_UA',
     name: 'UAH',
     symbol: '₴',
     decimalDigits: 0,
   );
   ```

5. From the café directory, run `flutter analyze`, then restart the app with the same target or `flutter run -d chrome`. At checkout, predict the total before tapping **+**, then **−**. Confirm **85 ₴ → 170 ₴ → 85 ₴**. Show a partner the line that calculates the amount and the call that formats it. Include both pubspec files when you commit this exercise.

Continue with [Classwork 3](../classwork/) in its own starter.
