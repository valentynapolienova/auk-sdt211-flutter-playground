import 'package:flutter_test/flutter_test.dart';
import 'package:routing_motion/main.dart';

void main() {
  testWidgets('Starter opens the event list', (tester) async {
    await tester.pumpWidget(const CampusApp());
    expect(find.text('Campus film night'), findsOneWidget);
  });
}
