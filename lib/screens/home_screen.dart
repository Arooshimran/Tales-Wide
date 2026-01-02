import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:booksappusinglibrivox/services/open_library_service.dart';
import 'package:booksappusinglibrivox/services/omdb_service.dart';
import 'package:booksappusinglibrivox/models/book.dart';
import 'package:booksappusinglibrivox/models/movie.dart';
import 'package:booksappusinglibrivox/screens/detail_screen.dart';
import 'package:booksappusinglibrivox/screens/movie_detail_screen.dart';
import 'package:booksappusinglibrivox/screens/search_screen.dart';
import 'package:booksappusinglibrivox/screens/audiobook_screen.dart';
import 'package:booksappusinglibrivox/screens/trivia_screen.dart';
import 'package:booksappusinglibrivox/screens/audiobook_screen_preview.dart';
import 'package:booksappusinglibrivox/screens/upcoming_books_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final OpenLibraryService _openLibraryService = OpenLibraryService();
  final OMDbService _omdbService = OMDbService();

  List<Book> _madeForYouBooks = [];
  List<Book> _topHitsTodayBooks = [];
  List<Movie> _featuredMovies = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadFeaturedContent();
  }

  void _loadFeaturedContent() async {
    try {
      final booksMadeForYou = await _openLibraryService.searchBooks("fiction");
      final booksTopHitsToday = await _openLibraryService.searchBooks("bestseller");
      final movies = await _omdbService.searchMovies("action");

      setState(() {
        _madeForYouBooks = booksMadeForYou;
        _topHitsTodayBooks = booksTopHitsToday;
        _featuredMovies = movies;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('Error'),
          content: Text('Failed to fetch data. Please try again later.'),
          actions: [
            TextButton(
              child: Text('OK'),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        toolbarHeight: 150,
        iconTheme: IconThemeData(color: Colors.white),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Hello, User",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              "Find what suits you best!",
              style: TextStyle(
                fontSize: 16,
                color: Colors.white,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: Colors.white),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SearchScreen(),
                ),
              );
            },
          ),
          IconButton(
            icon: Icon(Icons.library_books, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AudiobookScreen(),
                ),
              );
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: Container(
          color: Colors.black,
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: BoxDecoration(
                  color: Colors.black,
                ),
                child: Text(
                  'Menu',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                  ),
                ),
              ),
              ListTile(
                leading: Icon(Icons.home, color: Colors.white),
                title: Text('Home', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.search, color: Colors.white),
                title: Text('Search', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SearchScreen(),
                    ),
                  );
                },
              ),
              ListTile(
                leading: Icon(Icons.movie, color: Colors.white),
                title: Text(
                  'Upcoming Book Adaptations',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => UpcomingBooksScreen(),
                    ),
                  );
                },
              ),
              ListTile(
                leading: Icon(Icons.music_note, color: Colors.white),
                title: Text(
                  'Sneak peek into our Audiobooks Feature!',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AudioBookPreviewScreen(),
                    ),
                  );
                },
              ),
              ListTile(
                leading: Icon(Icons.star_outlined, color: Colors.white),
                title: Text(
                  'Trivia',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => TriviaScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      backgroundColor: Colors.black26,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [/*
            SizedBox(height: 10),
            TextField(
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey[200],
                hintText: "Search for your favorite books",
                prefixIcon: Icon(Icons.search, color: Colors.grey),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),*/
            SizedBox(height: 20),
            _isLoading
                ? Expanded(child: _buildShimmerEffect())
                : Expanded(
              child: ListView(
                children: [
                  _buildCategorySection('Timeless Treasures', _madeForYouBooks),
                  _buildCategorySection('Tending Now', _topHitsTodayBooks),
                  _buildCategorySection('Featured Movies', _featuredMovies),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShimmerEffect() {
    return ListView(
      children: [
        _buildShimmerCategory('Timeless Treasures'),
        SizedBox(height: 10),
        _buildShimmerCategory('Trending Now'),
        SizedBox(height: 10),
        _buildShimmerCategory('Featured Movies'),
      ],
    );
  }

  Widget _buildShimmerCategory(String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        SizedBox(height: 10),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(5, (index) => _buildShimmerItem()),
          ),
        ),
      ],
    );
  }

  Widget _buildShimmerItem() {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: Container(
          width: 100,
          height: 150,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }

  Widget _buildCategorySection(String title, List<dynamic> items) {
    if (items.isEmpty) {
      return Container();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        SizedBox(height: 10),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (var item in items)
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: _buildListItem(item),
                ),
            ],
          ),
        ),
        SizedBox(height: 20),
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
                : Icon(Icons.book, size: 100, color: Colors.grey),
            SizedBox(height: 5),
            Text(
              item.title,
              style: TextStyle(fontSize: 14, color: Colors.white),
            ),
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
                ?
            Image.network(item.poster!, width: 100, height: 150)
                : Icon(Icons.movie, size: 100, color: Colors.grey),
            SizedBox(height: 5),
            Text(
              item.title,
              style: TextStyle(fontSize: 14, color: Colors.white),
            ),
          ],
        ),
      );
    } else {
      return Container();
    }
  }
}