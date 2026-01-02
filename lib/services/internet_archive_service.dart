import 'dart:convert';
import 'package:http/http.dart' as http;

class InternetArchiveService {
  static const String apiUrl = 'https://archive.org/advancedsearch.php';

  // Fetch audiobooks for the home screen
  static Future<List<dynamic>> fetchAudiobooks() async {
    final query =
        '$apiUrl?q=mediatype:(audio) AND collection:(librivoxaudio)&fl[]=identifier,title,creator&rows=20&output=json';
    final response = await http.get(Uri.parse(query));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['response']['docs'];
    } else {
      throw Exception('Failed to fetch audiobooks');
    }
  }

  // Search for audiobooks based on a user query
  static Future<List<dynamic>> searchAudiobooks(String query) async {
    final searchUrl =
        '$apiUrl?q=mediatype:(audio) AND collection:(librivoxaudio) AND ($query)&fl[]=identifier,title,creator&rows=20&output=json';
    final response = await http.get(Uri.parse(searchUrl));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['response']['docs'];
    } else {
      throw Exception('Failed to search audiobooks');
    }
  }
}
