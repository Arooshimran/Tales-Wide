import 'dart:async';
import 'package:flutter/material.dart';
import 'package:booksappusinglibrivox/models/movie.dart';
import 'package:booksappusinglibrivox/models/book.dart';
import 'package:booksappusinglibrivox/screens/movie_detail_screen.dart';
import 'package:booksappusinglibrivox/screens/detail_screen.dart';
import 'package:booksappusinglibrivox/services/open_library_service.dart';
import 'package:booksappusinglibrivox/services/omdb_service.dart';

class SearchScreen extends StatefulWidget {
  @override
  _SearchScreenState createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final OpenLibraryService _openLibraryService = OpenLibraryService();
  final OMDbService _omdbService = OMDbService();
  final TextEditingController _searchController = TextEditingController();

  List<Book> _searchedBooks = [];
  List<Movie> _searchedMovies = [];
  bool _isSearching = false;
  String _errorMessage = '';
  Timer? _debounce;

  void _search(String query) {
    if (_debounce?.isActive ?? false) _debounce?.cancel();

    _debounce = Timer(const Duration(milliseconds: 500), () async {
      if (query.trim().isEmpty) {
        setState(() {
          _searchedBooks = [];
          _searchedMovies = [];
          _errorMessage = '';
        });
        return;
      }

      setState(() {
        _isSearching = true;
        _errorMessage = '';
        _searchedBooks = [];
        _searchedMovies = [];
      });

      try {
        final results = await Future.wait([
          _openLibraryService.searchBooks(query.trim()),
          _omdbService.searchMovies(query.trim()),
        ]);

        final books = results[0] as List<Book>;
        final movies = results[1] as List<Movie>;

        setState(() {
          _searchedBooks = books ?? [];
          _searchedMovies = movies ?? [];
          _isSearching = false;

          if (_searchedBooks.isEmpty && _searchedMovies.isEmpty) {
            _errorMessage = 'No results found for your search.';
          }
        });
      } catch (e) {
        setState(() {
          _isSearching = false;
          _errorMessage = 'Failed to search. Please try again later.';
        });
      }
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Search', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
      ),
      backgroundColor: Colors.black26,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              decoration: InputDecoration(hintText: 'Search for books or movies'),
              style: TextStyle(color: Colors.white54),
              onChanged: _search,
            ),
            SizedBox(height: 20),
            _isSearching
                ? CircularProgressIndicator()
                : _errorMessage.isNotEmpty
                ? Text(_errorMessage, style: TextStyle(color: Colors.red))
                : Expanded(
              child: ListView(
                children: [
                  _buildSearchSection('Books', _searchedBooks),
                  _buildSearchSection('Movies', _searchedMovies),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchSection(String title, List<dynamic> items) {
    if (items.isEmpty) {
      return Container();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
        SizedBox(height: 5),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: items.map((item) => _buildListItem(item)).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildListItem(dynamic item) {
    if (item is Book) {
      return GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(book: item),
            ),
          );
        },
        child: Column(
          children: [
            item.coverUrl != null
                ? Image.network(item.coverUrl!, width: 100, height: 150)
                : Icon(Icons.book, size: 100),
            Text(item.title, style: TextStyle(fontSize: 14, color: Colors.white54)),
          ],
        ),
      );
    } else if (item is Movie) {
      return GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => MovieDetailScreen(movie: item),
            ),
          );
        },
        child: Column(
          children: [
            item.poster != null
                ? Image.network(item.poster!, width: 100, height: 150)
                : Icon(Icons.movie, size: 100),
            Text(item.title, style: TextStyle(fontSize: 14, color: Colors.white54)),
          ],
        ),
      );
    }
    return Container();
  }
}
