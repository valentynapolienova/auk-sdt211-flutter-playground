import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:routing_motion/main.dart';
import 'package:routing_motion/motion_lab.dart';
import 'package:routing_motion/router_main.dart';

void main() {
  testWidgets('Back cancels; Save returns a result to the existing list', (
    tester,
  ) async {
    await tester.pumpWidget(const CampusApp());
    await tester.tap(find.text('Campus film night'));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Saved to your list'), findsNothing);
    await tester.tap(find.text('Campus film night'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save and return'));
    await tester.pumpAndSettle();
    expect(find.text('Saved to your list'), findsOneWidget);
    expect(find.text('Save and return'), findsNothing);
  });

  testWidgets('Animation reuses the panel between ticks', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: MotionLab())),
    );
    Future<int> play() async {
      await tester.tap(find.text('Play animation'));
      await tester.pump();
      for (var i = 0; i < 25; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      final text = tester
          .widget<Text>(find.byKey(const ValueKey('build-report')))
          .data!;
      return int.parse(text.split(': ').last);
    }

    final baseline = await play();
    await tester.tap(find.byType(SwitchListTile));
    await tester.pumpAndSettle();
    final reused = await play();
    expect(baseline, greaterThan(5));
    expect(reused, lessThan(baseline));
    expect(reused, lessThanOrEqualTo(1));
  });

  testWidgets(
    'Reduced motion keeps content available without starting a ticker',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: MediaQuery(
            data: const MediaQueryData(disableAnimations: true),
            child: const Scaffold(body: MotionLab()),
          ),
        ),
      );
      await tester.tap(find.text('Play animation'));
      await tester.pump();
      expect(find.text('Campus film night'), findsOneWidget);
      expect(
        find.text('Motion reduced. The event information stays available.'),
        findsOneWidget,
      );
      await tester.pumpAndSettle();
      expect(tester.binding.transientCallbackCount, 0);
    },
  );

  for (final id in ['film', 'missing']) {
    testWidgets('Direct route resolves event ID $id', (tester) async {
      final router = makeRouter(initialLocation: '/events/$id');
      await tester.pumpWidget(RouterApp(router: router));
      await tester.pumpAndSettle();
      expect(
        find.text(id == 'film' ? 'Campus film night' : 'Event not found'),
        findsOneWidget,
      );
      await tester.tap(find.text('All events'));
      await tester.pumpAndSettle();
      expect(find.text('Events'), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
      router.dispose();
    });
  }
}
