import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:api_async/books_api.dart';
import 'package:api_async/books_cubit.dart';
import 'package:api_async/main.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('parses the captured Open Library response', () async {
    final body = File('test/fixtures/open_library_search.json').readAsStringSync();
    final client = MockClient((_) async => http.Response(body, 200));
    addTearDown(client.close);
    final books = await BooksApi(client).fetchBooks();
    expect(books, hasLength(5));
    expect(books.first.id, '/works/OL450063W');
    expect(books.first.title, contains('Frankenstein'));
  });
  test('parses books and accepts a successful empty list', () async {
    final client = MockClient((request) async {
      expect(request.url.host, 'openlibrary.org');
      expect(request.url.path, '/search.json');
      expect(request.url.queryParameters, {
        'title': 'frankenstein',
        'limit': '5',
        'fields': 'key,title',
      });
      return http.Response(
        '{"docs":[{"key":"/works/OL450063W","title":"Frankenstein"}]}',
        200,
      );
    });
    addTearDown(client.close);
    final books = await BooksApi(client).fetchBooks();
    expect(books.single.id, '/works/OL450063W');
    final empty = MockClient((_) async => http.Response('{"docs":[]}', 200));
    addTearDown(empty.close);
    expect(await BooksApi(empty).fetchBooks(), isEmpty);
  });
  test('keeps HTTP, malformed JSON and wrong schema as failures', () async {
    for (final response in [
      http.Response('Unavailable', 503),
      http.Response('{', 200),
      http.Response('{"docs":[{"key":84,"title":"Book"}]}', 200),
      http.Response('{"docs":null}', 200),
      http.Response('{"docs":[{"key":"","title":"Book"}]}', 200),
    ]) {
      final client = MockClient((_) async => response);
      addTearDown(client.close);
      await expectLater(
        BooksApi(client).fetchBooks(),
        throwsA(
          response.statusCode == 503
              ? isA<ApiFailure>()
              : isA<FormatException>(),
        ),
      );
    }
  });
  test('timeout ends waiting even if the source later succeeds', () async {
    final pending = Completer<http.Response>();
    final client = MockClient((_) => pending.future);
    addTearDown(client.close);
    final request = BooksApi(
      client,
      timeout: const Duration(milliseconds: 10),
    ).fetchBooks();
    await expectLater(request, throwsA(isA<TimeoutException>()));
    pending.complete(http.Response('{"docs":[]}', 200));
  });
  test('failed refresh retains books, then a retry can recover', () async {
    var fail = false;
    final client = MockClient(
      (_) async => fail
          ? throw http.ClientException('offline')
          : http.Response(
              '{"docs":[{"key":"/works/OL450063W","title":"Book"}]}',
              200,
            ),
    );
    addTearDown(client.close);
    final cubit = BooksCubit(BooksApi(client));
    addTearDown(cubit.close);
    await cubit.load();
    fail = true;
    await cubit.load();
    expect(cubit.state.status, LoadStatus.failure);
    expect(cubit.state.books.single.id, '/works/OL450063W');
    expect(cubit.state.message, contains('connection'));
    fail = false;
    await cubit.load();
    expect(cubit.state.status, LoadStatus.ready);
    expect(cubit.state.message, isNull);
  });
  test(
    'duplicate loads make one request and closing ignores late completion',
    () async {
      var requests = 0;
      final pending = Completer<http.Response>();
      final client = MockClient((_) {
        requests++;
        return pending.future;
      });
      addTearDown(client.close);
      final cubit = BooksCubit(BooksApi(client));
      final first = cubit.load();
      await cubit.load();
      await Future<void>.delayed(Duration.zero);
      expect(requests, 1);
      await cubit.close();
      pending.complete(http.Response('{"docs":[]}', 200));
      await first;
    },
  );
  testWidgets('loading disables repeats and the empty result has a message', (
    tester,
  ) async {
    await tester.pumpWidget(const BooksApp());
    expect(find.text('Loading books…'), findsOneWidget);
    expect(
      tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
      isNull,
    );
    await tester.pumpAndSettle();
    expect(
      find.text('Frankenstein; Or, The Modern Prometheus'),
      findsOneWidget,
    );
    await tester.tap(find.text('Normal'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Empty results').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Load books'));
    await tester.pumpAndSettle();
    expect(
      find.text('No books found. Try another query or load again.'),
      findsOneWidget,
    );
  });
}
