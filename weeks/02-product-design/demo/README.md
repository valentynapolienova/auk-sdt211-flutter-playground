# Lecture 02 · From a design to a kanji quiz

**Run target:** `02 · Demo · Kanji quiz`. From this folder run `flutter pub get`, then `flutter run -d chrome`.

**Design brief.** A beginning Japanese learner sees 上, chooses an English meaning, and learns what to do next. The smallest useful flow is question → choice → feedback, with a second attempt after a wrong choice.

1. Before running the app, sketch the question state and both possible feedback states. Predict what a learner will need after tapping **Down**.
2. Run the demo. Choose **Down**, read the feedback, tap **Retry**, and choose **Up**. Try it again on a narrow window or with larger system text.
3. Open [lib/main.dart](lib/main.dart). Trace the `answer` value through those steps. Ask your assistant to change one design decision: “Put the two choices side by side when they fit, and stack them on a narrow phone. Preserve both feedback paths.”
4. Review the diff. Run the same paths before and after the change, and explain which layout you would keep for this user.
