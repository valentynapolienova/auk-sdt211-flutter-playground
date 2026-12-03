# Classwork 3 · Recreate a screen and fix its overflow

**30 minutes, individually or in pairs.** You are reviewing an AI-generated café menu. Your job is to reproduce a layout failure, fix it and defend your choice using the same test before and after.

<img src="menu-reference.png" width="390" alt="Common Room café menu: drink photo left, name and ingredients in the middle, price right, pickup time and Review order below.">

[Open the reference image to attach to your coding agent](menu-reference.png)

### 1. Open the starter and attach the image · 3 min

Open the repository root in VS Code. Select **03 · Classwork · Recreate a screen and fix its overflow**, choose Chrome and press **F5**. Open your coding agent in [starter](starter/). Attach **menu-reference.png** from this folder. Tell the agent to edit the actual app.

### 2. Generate the first draft · 8 min

> Recreate the attached café menu in CafeMenu in lib/main.dart. Lay out the drink as a Row with the existing photo, a plain Column for the name and ingredients, and the price. Let each of those three children take its natural width for this first draft. Reuse the existing Review order action. Apply the edit and stop after this version.

Run the draft at **390 logical pixels**. Compare the grouping with the reference and tap **Review order**. Point to the outer row and its three content children in the generated code.

### 3. Capture the failure · 7 min

Change the menu drink name to **Seasonal iced vanilla oat latte with cinnamon cold foam**. In Chrome DevTools, turn on the device toolbar, choose Responsive and set the width to **320**. Run in debug mode. Save the warning or a screenshot of the striped edge. Identify the child that requested too much width. If AI already made the row responsive, temporarily put its plain text column directly in the row and reproduce the first draft.

### 4. Fix it yourself and explain your choice · 12 min

Before asking AI anything else, predict one change that would give the middle group a finite width. Apply it yourself. Keep the full name, photo, price and font size. At **320** and **390**, check that the title wraps, the price stays visible, and **Review order** opens checkout.

Show a partner the before and after at 320. Point to the line you changed. Explain **which parent now sets the text width**, **what happens when the row gets narrower**, and **why your fix serves this design better than one alternative**. Use the full title and visible price as evidence.

Terminal launch from the repository root:

```sh
cd weeks/03-dart-flutter-foundations/classwork/starter
flutter pub get
flutter run -d chrome
```
