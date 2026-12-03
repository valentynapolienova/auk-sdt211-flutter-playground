import 'package:reading_tracker/book.dart';

void main() {
  for (final book in books) {
    // The console output is the result of this prediction exercise.
    // ignore: avoid_print
    print('${book.title} — ${progressLabel(book)}');
  }
}
