# Classwork 01 · Can a three-seat event take four bookings?

## Your task

Generate a booking screen and find out whether a fourth person can take a seat. Work with a partner and compare two independently generated apps.

## Start here

Run **01 · Classwork · Booking starter** once to check your setup. For the CLI, enter [starter](starter/) and run `flutter pub get`, then `flutter run -d chrome`.

Start a fresh AI chat in the **starter** folder. Give everyone the same prompt:

> Write a one-screen Flutter app for a campus event with three seats. Show the number of seats remaining and a “Reserve a seat” button. Each tap books one seat. Once the last seat is taken, disable the button and show “Sold out”. Use Flutter's built-in widgets and keep the example in lib/main.dart.

## Try it

1. Predict what you will see after the third tap and after an attempted fourth tap.
2. Run the changed starter. Record the count and button behavior at launch, after one reservation, when the final seat goes, and when you try again.
3. Swap with another pair. Compare both apps against the prompt. If both pass, select **01 · Classwork · Booking sample**, or run `flutter run -d chrome -t lib/booking_sample.dart` from the starter folder. Apply the same checks.
4. Reproduce one failure, find its cause, and make a small fix in the entry point you tested. Restart the app and repeat the same taps.

## Be ready to show

Demonstrate the boundary case and point to the code that controls whether a booking is possible. Explain how your check distinguished a disabled-looking button from a disabled button.
