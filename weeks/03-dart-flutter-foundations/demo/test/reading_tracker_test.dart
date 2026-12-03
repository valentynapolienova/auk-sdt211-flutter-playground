import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reading_tracker/book.dart';
import 'package:reading_tracker/main.dart';

void main() {
  testWidgets('each book keeps its progress when opened from the list', (
    tester,
  ) async {
    await tester.pumpWidget(const ReadingTracker());
    for (final book in books) {
      expect(find.text(progressLabel(book)), findsWidgets);
      await tester.tap(find.text(book.title));
      await tester.pumpAndSettle();
      expect(find.text('Book details'), findsOneWidget);
      expect(find.text(book.title), findsOneWidget);
      expect(find.text(progressLabel(book)), findsOneWidget);
      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
    }
  });
}
