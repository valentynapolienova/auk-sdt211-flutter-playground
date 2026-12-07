# Lecture 4 · Campus sign-in

Compare the same sign-in form with route-owned `setState`, a route-owned Cubit, and a Cubit above the Navigator. This is the complete worked example; the [classwork starter](../classwork/) leaves both submission methods for you to implement.

## Run the demo

Open the repository root in VS Code. Select **04 · Demo · Campus sign-in**, choose **Chrome** and press **F5**. This activity is a standalone Flutter web project, using the course toolchain: Flutter 3.50.1 and Dart 3.14 or compatible.

From a terminal at the repository root:

```sh
cd weeks/04-state-cubit/demo
flutter pub get
flutter run -d chrome
```

## Try the form

1. Open **Route-owned setState**. Toggle **Show examples** and identify the local value that changes.
2. Submit an empty address, then `lee@`. Trace the field error back to `SignInState.emailError`.
3. Submit `offline@campus.test` to simulate a failed request. Edit it to `lee@campus.test`, tap twice quickly and follow the guard, pending state and completion message.
4. Repeat with **Route-owned Cubit** and **Cubit above Navigator**. Predict what the field and button remember after opening Help and returning, then after leaving the form and reopening it. Find each owner in `lib/main.dart`.

The service runs locally with fictional addresses and never delivers mail. A full app restart recreates all in-memory state.

## Follow the code

| File | What it does |
| --- | --- |
| `lib/sign_in_state.dart` | Defines the draft, submission stages, validation and delayed fake service. |
| `lib/local_page.dart` | Owns the feature state inside a route and calls `setState`. |
| `lib/sign_in_cubit.dart` | Owns the same feature's rules in a Cubit. |
| `lib/cubit_page.dart` | Connects the Cubit, builder and listener to the form. |
| `lib/sign_in_form.dart` | Draws the shared form, reports edits and keeps the examples toggle locally. |
| `lib/main.dart` | Opens the three variants and sets the scope of each Cubit. |
| `test/sign_in_test.dart` | Checks validation, duplicate submission, retry, closing a pending Cubit and route lifetime. |

From this project's folder:

```sh
flutter analyze
flutter test
flutter test --plain-name "invalid input stays local and sends zero requests"
```
