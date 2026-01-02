import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/book.dart';

class OpenLibraryService {
  final String baseUrl = 'https://openlibrary.org/search.json';

  Future<List<Book>> searchBooks(String query) async {
    final response = await http.get(Uri.parse('$baseUrl?q=$query&limit=5'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> docs = data['docs'];

      return docs.map((doc) => Book.fromJson(doc)).toList();
    } else {
      throw Exception('Failed to load books');
    }
  }
}
