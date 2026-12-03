# Maintaining the SDT 211 playground

- Add each lecture under `weeks/NN-topic/`. Keep the lecture demo and classwork independent. Homework belongs in students’ personal app repositories.
- Give every runnable demo, classwork starter, and additional app entry point a named root VS Code launch configuration in the same change. Use the week, activity type, and short title. Set the Flutter project's `cwd` and the exact `program`. Let the student choose the device.
- Link the student instructions from the root activity table. Include the matching launch name and an equivalent `flutter run` command. Verify each new target from its own project before adding the week.
- Write classwork instructions for the student. Give them a specific task to try and an observable result to show. Keep discovery questions open until the peer test or debrief.
- Omit duration estimates from all classwork in this repository, including activity introductions, step headings and prompts.
