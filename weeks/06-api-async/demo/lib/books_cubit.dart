import 'package:flutter_bloc/flutter_bloc.dart';

import 'books_api.dart';

enum LoadStatus { initial, loading, ready, failure }

class BooksState {
  const BooksState({
    this.status = LoadStatus.initial,
    this.books = const [],
    this.message,
  });
  final LoadStatus status;
  final List<Book> books;
  final String? message;
  bool get busy => status == LoadStatus.loading;
}

class BooksCubit extends Cubit<BooksState> {
  BooksCubit(this.api) : super(const BooksState());
  final BooksApi api;

  Future<void> load() async {
    if (isClosed || state.busy) return;
    final previous = state.books;
    emit(BooksState(status: LoadStatus.loading, books: previous));
    try {
      final books = await api.fetchBooks();
      if (isClosed) return;
      emit(BooksState(status: LoadStatus.ready, books: books));
    } catch (error) {
      if (isClosed) return;
      emit(
        BooksState(
          status: LoadStatus.failure,
          books: previous,
          message: failureMessage(error),
        ),
      );
    }
  }
}
