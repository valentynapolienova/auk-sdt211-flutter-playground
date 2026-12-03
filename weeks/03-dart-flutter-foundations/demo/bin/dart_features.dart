import 'dart:io';

import 'package:reading_tracker/book.dart';

void main() {
  var page = 30; // Inferred as int.
  page++;
  final original = books.first;
  final updated = original.resumeAt(page);
  stdout.writeln('${original.savedPage} → ${updated.savedPage}');

  final unread = books.last;
  final openingPage = unread.savedPage ?? 1;
  stdout.writeln('${progressLabel(unread)} · open at page $openingPage');

  const favorites = <String>{'The Hobbit'};
  final labels = [
    for (final book in books)
      if (favorites.contains(book.title)) '★ ${book.title}',
  ];
  stdout.writeln(labels.join(', '));

  final started = books.where((book) => book.hasStarted);
  stdout.writeln([for (final book in started) book.title]);
}
