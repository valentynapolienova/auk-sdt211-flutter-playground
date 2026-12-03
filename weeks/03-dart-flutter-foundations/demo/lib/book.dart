class Book {
  const Book({required this.title, this.savedPage});

  final String title;
  final int? savedPage;

  bool get hasStarted => savedPage != null;

  Book resumeAt(int page) => Book(title: title, savedPage: page);
}

const books = [
  Book(title: 'The Hobbit', savedPage: 30),
  Book(title: 'A Wizard of Earthsea'),
];

String progressLabel(Book book) {
  final page = book.savedPage;
  if (page == null) return 'Not started';
  return 'Resume on page $page';
}
