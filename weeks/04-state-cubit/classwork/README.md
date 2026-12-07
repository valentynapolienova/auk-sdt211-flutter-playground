# Classwork 4 · Compare setState and Cubit

A student requests a campus sign-in link. Build the same Submit action twice. Then find out what the form remembers when the student leaves and comes back.

## 1. Open the starter

Open the repository root in VS Code. Select **04 · Classwork · Compare setState and Cubit**, choose **Chrome** and press **F5**. Open your coding agent in [starter](starter/). This is an independent Flutter web project, using the course toolchain: Flutter 3.50.1 and Dart 3.14 or compatible.

From a terminal at the repository root:

```sh
cd weeks/04-state-cubit/classwork/starter
flutter pub get
flutter run -d chrome
```

Open **Route-owned setState** and type an address. The shared form and navigation already work. Tapping **Send link** has no effect until you implement the two `submit()` methods. The service is simulated and never delivers mail.

## 2. Finish the same feature twice

1. Open `lib/sign_in_state.dart`. Find the two stored values and the getters `emailError` and `canSubmit`. Predict their values for an empty draft.
2. Complete `submit()` in `lib/local_page.dart`. Return if submission is blocked. For an invalid draft, change the stage to `invalid` and stop. For a valid draft, change it to `sending`, await `sendDemoLink(form.address)`, check `mounted`, then show `sent` or `failed`. Put each state assignment inside `setState`. After success, call the supplied `showSentMessage(context)` once.
3. Implement the same decisions in `lib/sign_in_cubit.dart`. Use `state`, `emit(state.at(…))`, the supplied `sendLink` function and `isClosed`. The page already listens for success. Find its listener in `lib/cubit_page.dart`.

**If you use AI:** ask it to trace one input through your method. Predict the stopping line yourself, run the case and record what the screen did. Be ready to point to the line that confirms or corrects the explanation.

## 3. Try the same inputs in both versions

| Try this | Check on screen |
| --- | --- |
| Leave the field empty, then try `lee@`. | Each tap gives the appropriate field error. Neither shows “Sending…”. |
| Enter `offline@campus.test` and submit. | “Sending…” appears, then “Try again”. You can edit or retry. |
| Enter `lee@campus.test` and tap twice quickly. | One request completes and one confirmation appears. Find the guard that blocks the second invocation. |

From the starter folder:

```sh
flutter analyze
flutter test
```

The tests specify the finished behavior and are expected to fail until both `TODO(classwork)` methods are complete. They exercise both implementations and count calls through a fake service. If a test fails, compare its expected stage with the first stage where yours differs. A complete worked example is in the [lecture demo](../demo/).

## 4. What survives Back?

For each row, first open that version, enter `lee@campus.test` and reach **Link requested**. Predict both outcomes. Open **Help** and return. Next, press Back on the *form* to reach the launcher and reopen the same version. Record both the field text and the button label.

| Version | Help and back: predict / observe | Leave form and reopen: predict / observe |
| --- | --- | --- |
| Route-owned setState | _____ / _____ | _____ / _____ |
| Route-owned Cubit | _____ / _____ | _____ / _____ |
| Cubit above Navigator | _____ / _____ | _____ / _____ |

## Show your result

- Demonstrate one invalid and one successful submit. Trace one tap from its callback to the button label.
- Show your completed table. Open `lib/main.dart` and point to the owner that explains one difference.
- Name one value you would keep in local widget state and one rule you would keep in the Cubit. Explain one prediction you checked.
