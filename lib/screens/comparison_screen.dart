import 'package:flutter/material.dart';
import 'package:booksappusinglibrivox/models/movie.dart';
import 'package:booksappusinglibrivox/models/book.dart';

class MovieBookComparisonScreen extends StatelessWidget {
  final Movie movie;
  final Book book;

  MovieBookComparisonScreen({required this.movie, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(120.0),
        child: AppBar(
          title: Text(
            'Compare Movie & Book',
            style: TextStyle(
              fontSize: 22,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          backgroundColor: Colors.black,
          centerTitle: true,
          elevation: 0,
        ),
      ),
      backgroundColor: Colors.black26,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Movie Details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12.0),
                          child: movie.poster != null
                              ? Image.network(
                            movie.poster!,
                            width: 150,
                            height: 200,
                            fit: BoxFit.cover,
                          )
                              : Icon(Icons.movie_outlined, size: 150,color:  Colors.white54),
                        ),
                        SizedBox(height: 10),
                        Text(
                          movie.title ?? 'Unknown Title',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          movie.year != null ? 'Year: ${movie.year}' : 'Year: N/A',
                          style: TextStyle(fontSize: 16, color:  Colors.white),
                        ),
                      ],
                    ),
                  ),
                  VerticalDivider(color: Colors.grey.shade400, thickness: 1, width: 20),
                  // Book Details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12.0),
                          child: book.coverUrl != null
                              ? Icon(
                            Icons.book_outlined,
                            size: 150,
                            color: Colors.white54,
                          )
                              : Icon(
                            Icons.book,
                            size: 150,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          book.title,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white54,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Author: ${book.author}',
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),

              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 4,
                color: Colors.black26,
                margin: EdgeInsets.symmetric(vertical: 10),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Movie Plot:',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color:  Colors.white,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        movie.plot ?? 'Plot not available',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white54,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 4,
                color: Colors.black26,
                margin: EdgeInsets.symmetric(vertical: 10),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Book Description:',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color:  Colors.white, // Updated Text Color
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        book.description ?? 'No description available',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white54,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
