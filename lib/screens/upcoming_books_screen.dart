import 'package:flutter/material.dart';
import 'package:booksappusinglibrivox/models/upcoming_books.dart';
import 'package:booksappusinglibrivox/screens/upcoming_detail_screen.dart';

class UpcomingBooksScreen extends StatelessWidget {
  final List<Color> cardColors = [
    Color(0xFFD28F9D),
    Color(0xFFA4C9D6),
    Color(0xFFB2C88D),
    Color(0xFFDEB777),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Upcoming Book Adaptations",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.black26,
      ),
      backgroundColor: Colors.black26,
      body: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Get Ready for the Big Screen!",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
            SizedBox(height: 10),
            Text(
              "Explore the latest upcoming movie adaptations of your favorite books. Find out which stories are making their way to theaters soon!",
              style: TextStyle(
                color: Colors.white54,
                fontSize: 16,
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: upcomingBooks.length,
                itemBuilder: (context, index) {
                  final book = upcomingBooks[index];
                  final color = cardColors[index % cardColors.length];

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BookDetailScreen(book: book),
                        ),
                      );
                    },
                    child: Card(
                      color: color,
                      margin: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                      elevation: 5,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              book.title,
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              "Tap to see details",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
