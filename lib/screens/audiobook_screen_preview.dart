import 'package:flutter/material.dart';
import 'package:booksappusinglibrivox/screens/audiobook_player_screen.dart';

class AudioBookPreviewScreen extends StatelessWidget {
  final List<Map<String, String>> books = [
    {
      'category': 'For the Classic Lovers',
      'title': 'Pride and Prejudice',
      'author': 'Jane Austen',
      'cover': 'assets/book1_cover.jpg',
      'bookId': '1',
    },
    {
      'category': 'Audiobooks for Kids',
      'title': 'Peter Pan',
      'author': 'J.M Barrie',
      'cover': 'assets/book3_cover.jpg',
      'bookId': '3',
    },
    {
      'category': 'Sci-Fi Treasures',
      'title': 'The Time Machine',
      'author': 'H.G Wells',
      'cover': 'assets/book2_cover.jpg',
      'bookId': '2',
    },
  ];

  final List<Color> tileColors = [
    Color(0xFF7BA8CA),
    Color(0xFF91C1CA),
    Color(0xFF6F98B6),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Audiobooks',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold,color: Colors.white),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.black26,
      ),
      backgroundColor: Colors.black26,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: books.length,
          itemBuilder: (context, index) {
            final book = books[index];
            final color = tileColors[index % tileColors.length];
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Text(
                    book['category']!,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AudioBookScreen(
                          bookId: book['bookId']!,
                          title: book['title']!,
                          author: book['author']!,
                          cover: book['cover']!,
                        ),
                      ),
                    );
                  },
                  child: Container(
                    margin: EdgeInsets.only(bottom: 24.0),
                    padding: EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(12.0),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.4),
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12.0),
                          child: Image.asset(
                            book['cover']!,
                            height: 100,
                            width: 80,
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                book['title']!,
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                book['author']!,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey[700],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
