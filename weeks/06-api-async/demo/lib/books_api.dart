import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

class Book {
  const Book({required this.id, required this.title});
  final String id;
  final String title;

  factory Book.fromJson(Object? value) {
    if (value is! Map<String, dynamic>) {
      throw const FormatException('Expected a book object');
    }
    final id = value['key'];
    final title = value['title'];
    if (id is! String ||
        id.trim().isEmpty ||
        title is! String ||
        title.trim().isEmpty) {
      throw const FormatException('Invalid book id or title');
    }
    return Book(id: id, title: title);
  }
}

class ApiFailure implements Exception {
  const ApiFailure(this.message);
  final String message;
  @override
  String toString() => message;
}

class BooksApi {
  BooksApi(this.client, {this.timeout = const Duration(seconds: 8)});
  final http.Client client;
  final Duration timeout;

  Future<List<Book>> fetchBooks() async {
    final uri = Uri.https('openlibrary.org', '/search.json', {
      'title': 'frankenstein',
      'limit': '5',
      'fields': 'key,title',
    });
    final response = await client.get(uri).timeout(timeout);
    if (response.statusCode != 200) {
      throw ApiFailure(
        'Server returned HTTP ${response.statusCode}. Try again later.',
      );
    }
    final decoded = jsonDecode(utf8.decode(response.bodyBytes));
    if (decoded is! Map<String, dynamic> || decoded['docs'] is! List) {
      throw const FormatException('Expected a docs list');
    }
    // shortcut: first page only, add pagination when the feature needs more results.
    return List<Book>.unmodifiable(
      (decoded['docs'] as List).map(Book.fromJson),
    );
  }
}

String failureMessage(Object error) {
  if (error is TimeoutException)
    return 'This request took too long. Try again.';
  if (error is http.ClientException) {
    return 'Could not reach the service. Check your connection and try again.';
  }
  if (error is FormatException)
    return 'The service returned data this app cannot read.';
  if (error is ApiFailure) return error.message;
  return 'Could not load books. Try again.';
}
