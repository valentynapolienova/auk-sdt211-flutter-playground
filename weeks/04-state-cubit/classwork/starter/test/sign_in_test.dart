import 'dart:async';
import 'package:campus_sign_in/main.dart';
import 'package:campus_sign_in/sign_in_cubit.dart';
import 'package:campus_sign_in/sign_in_state.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('invalid input stays local and sends zero requests', () async {
    var calls = 0;
    final cubit = SignInCubit(
      sendLink: (_) async {
        calls++;
        return true;
      },
    );
    addTearDown(cubit.close);
    await cubit.submit();
    expect(cubit.state.stage, Stage.invalid);
    expect(cubit.state.emailError, 'Enter your email.');
    cubit.emailChanged('lee@');
    await cubit.submit();
    expect(cubit.state.stage, Stage.invalid);
    expect(calls, 0);
  });

  test('one pending request can fail, then the user can retry', () async {
    final requests = <Completer<bool>>[];
    final cubit = SignInCubit(
      sendLink: (address) {
        expect(address, 'lee@campus.test');
        requests.add(Completer<bool>());
        return requests.last.future;
      },
    );
    addTearDown(cubit.close);
    cubit.emailChanged(' lee@campus.test ');
    final stages = <Stage>[];
    final finished = cubit.stream.map((s) => s.stage).take(4).toList();
    final first = cubit.submit();
    await cubit.submit();
    cubit.emailChanged('another@campus.test');
    expect(cubit.state.stage, Stage.sending);
    expect(requests.length, 1);
    requests.first.complete(false);
    await first;
    final retry = cubit.submit();
    requests.last.complete(true);
    await retry;
    await cubit.submit();
    stages.addAll(await finished);
    expect(stages, [Stage.sending, Stage.failed, Stage.sending, Stage.sent]);
    expect(requests.length, 2);
  });

  test('closing the Cubit releases it during a pending request', () async {
    final result = Completer<bool>();
    final cubit = SignInCubit(sendLink: (_) => result.future);
    cubit.emailChanged('lee@campus.test');
    final attempt = cubit.submit();
    await cubit.close();
    result.complete(true);
    await attempt;
  });

  for (final label in [
    'Route-owned setState',
    'Route-owned Cubit',
    'Cubit above Navigator',
  ]) {
    testWidgets('$label handles errors, success and route lifetime', (
      tester,
    ) async {
      await tester.pumpWidget(const CampusLab());
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Send link'));
      await tester.pumpAndSettle();
      expect(find.text('Enter your email.'), findsOneWidget);
      await tester.enterText(find.byType(TextFormField), 'offline@campus.test');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Send link'));
      await tester.pump();
      expect(find.text('Sending…'), findsOneWidget);
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();
      expect(find.text('Try again'), findsOneWidget);
      await tester.enterText(find.byType(TextFormField), 'lee@campus.test');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Send link'));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();
      expect(find.text('Link requested'), findsOneWidget);
      expect(find.text('Demo request completed.'), findsOneWidget);
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Open help'));
      await tester.pumpAndSettle();
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('Link requested'), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
      final shared = label == 'Cubit above Navigator';
      expect(
        find.text(shared ? 'Link requested' : 'Send link'),
        findsOneWidget,
      );
      expect(
        tester.widget<EditableText>(find.byType(EditableText)).controller.text,
        shared ? 'lee@campus.test' : '',
      );
      expect(find.text('Demo request completed.'), findsNothing);
    });
  }
}
