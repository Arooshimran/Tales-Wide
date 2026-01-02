import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie.dart';

class OMDbService {
  final String apiKey = '697fed51';
  final String baseUrl = 'https://www.omdbapi.com/';

  Future<List<Movie>> searchMovies(String query) async {
    final response = await http.get(Uri.parse('$baseUrl?s=$query&apikey=$apiKey'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> searchResults = data['Search'];

      return searchResults.map((movieData) => Movie.fromMap(movieData)).toList();
    } else {
      throw Exception('Failed to load movies');
    }
  }
}
