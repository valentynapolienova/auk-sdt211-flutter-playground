import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import 'book.dart';

void main() => runApp(const ReadingTracker());

class ReadingTracker extends StatelessWidget {
  const ReadingTracker({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Reading tracker',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF315F51)),
      ),
      home: const BookList(),
    );
  }
}

class BookList extends StatelessWidget {
  const BookList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My books')),
      body: ListView(
        children: [
          for (final book in books)
            ListTile(
              leading: SvgPicture.asset(
                'assets/book.svg',
                width: 32,
                height: 40,
              ),
              title: BookSummary(book: book),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => BookDetails(book: book),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class BookDetails extends StatelessWidget {
  const BookDetails({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Book details')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [BookSummary(book: book)],
      ),
    );
  }
}

class BookSummary extends StatelessWidget {
  const BookSummary({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(book.title, style: Theme.of(context).textTheme.titleMedium),
        Text(progressLabel(book)),
      ],
    );
  }
}
