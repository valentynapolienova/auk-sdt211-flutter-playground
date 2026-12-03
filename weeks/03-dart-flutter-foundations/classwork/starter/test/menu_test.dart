import 'package:cafe_layout/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('the menu opens checkout at 320 logical pixels', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 800);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(const CafeApp());
    await tester.tap(find.text('Review order'));
    await tester.pumpAndSettle();
    expect(find.text('Your order'), findsOneWidget);
    await tester.tap(find.byTooltip('Increase quantity'));
    await tester.pumpAndSettle();
    expect(find.text('₴170'), findsOneWidget);
    await tester.tap(find.text('Back to menu'));
    await tester.pumpAndSettle();
    expect(find.text('Review order'), findsOneWidget);
  });
}
