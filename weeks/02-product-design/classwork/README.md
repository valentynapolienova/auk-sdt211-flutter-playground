# Classwork 2 · Find and fix the UI

Run the prompt below, try the checkout on a phone-sized screen, and find **at least two design issues**. Fix both and repeat the same tasks to see what improved.

## 1. Generate your first draft

Work in [starter](starter/). The app includes the Common Room menu, a local drink photo, and a working checkout draft. Open your coding agent in that folder and give it the prompt below. Ask it to apply the changes to the app. Save the generated version so you can compare it with your fixes.

> Implement a real, interactive checkout page for Common Room, a fictional campus café. Use the project’s existing navigation and styling conventions, and make the checkout reachable from the app’s normal starting screen.
>
> A student stops at the library café between classes. They’ve selected one iced oat latte for ₴85, scheduled for pickup today at 12:40. They open checkout to double-check the order before placing it.
>
> Give the café a warm cream background, espresso-brown typography, a small drink photo, and natural wording. Include the order details, quantity controls, total, “Back to menu,” and “Place order.” Changing the quantity must recalculate the total. “Back to menu” must work. Placing the order must show “Order confirmed” on the same screen. Use local state and sample data.
>
> This is a first draft for a usability session. Make it look credible at first glance, with a few (at least 4) subtle design decisions that a student might question when trying to complete the order on a phone (this task is for students to find bad ui decisions). Choose those details yourself. Keep every action functional and let the interface speak for itself. Don't list these decisions.

## 2. Try the checkout

From the repository root in VS Code, choose **02 · Classwork · Find and fix the UI** and press **F5**. Or run the following from the terminal:

```sh
cd weeks/02-product-design/classwork/starter
flutter pub get
flutter run -d chrome
```

Use a phone, emulator, or narrow browser window. Open checkout from the café menu. Can you tell when to pick up your drink? Change the order to two lattes and check the total. Return to the menu, reopen checkout, change back to one latte, and place the order. Watch what happens after your tap.

## 3. Find two issues and fix them

For each issue, record **what you were trying to do**, **what happened**, and **one change that would help**. A partner can try the task while you watch. Take a screenshot of the first draft, implement your two fixes, and repeat the same steps.

## Be ready to show

Show the before and after screens. For each fix, point to the Flutter widget or property you changed and explain what was easier on the second attempt. Confirm that two lattes total ₴170 and that placing the order shows **Order confirmed**.
