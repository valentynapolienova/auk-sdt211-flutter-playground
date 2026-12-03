# Classwork 3 · Recreate a screen and fix its overflow

**30 minutes.** Rebuild the Common Room café menu from the reference. Then find out what happens when the café gives its drink a much longer name.

<img src="menu-reference.png" width="390" alt="Café menu reference with the drink photo, name and ingredients, and price on one row. Pickup information and a Review order button appear below.">

[Open the full-size reference](menu-reference.png)

### 1. Run the starter · 3 min

Start a local practice branch. Open the repository root in VS Code, select **03 · Classwork · Recreate a screen and fix its overflow**, choose Chrome and press **F5**. Tap **Review order**, then return to the menu.

### 2. Rebuild the menu · 10 min

Sketch the widget tree for the reference. Which items sit beside each other? Which belong together vertically? Edit the menu body in [lib/main.dart](starter/lib/main.dart). Reuse the drink photo and the existing **Review order** action. Compare your result at 390 logical pixels and check that the button still opens checkout.

Optional AI prompt (attach the reference):

> Sketch the parent and children you would use for the drink row. Then update my existing café menu to match this reference. Reuse the photo and the Review order action. Limit your edits to the menu body.

### 3. Reproduce the overflow · 7 min

Change the menu title **Iced oat latte** to **Seasonal iced vanilla oat latte with cinnamon cold foam**. In Chrome DevTools toggle the device toolbar, choose **Responsive**, set the width to **320** and hot reload. Capture the overflow stripe or warning and identify its row. If your first draft already wraps correctly, temporarily place the name-and-ingredients group directly in the row without a width limit. Repeat the same check.

### 4. Fix and explain · 10 min

Predict one change to the widget tree. Keep the long name, price, photo and font size. Repeat the check at **320** and **390**. The full name should wrap, the price should remain visible and **Review order** should still open checkout.

Show your before-and-after at the same width. Point to the parent that determines the text width. If you used AI, identify one generated line you tested and explain how its behavior changed.

**Terminal launch** from the repository root:

```sh
cd weeks/03-dart-flutter-foundations/classwork/starter
flutter pub get
flutter run -d chrome
```
