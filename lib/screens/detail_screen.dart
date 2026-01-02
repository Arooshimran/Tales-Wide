import 'package:flutter/material.dart';
import 'package:booksappusinglibrivox/models/book.dart';
import 'package:booksappusinglibrivox/models/movie.dart'; // Import the movie model
import 'package:url_launcher/url_launcher.dart';
import 'package:booksappusinglibrivox/screens/comparison_screen.dart';

class DetailScreen extends StatelessWidget {
  final Book book;

  const DetailScreen({required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(80.0),
        child: AppBar(
          backgroundColor: Colors.black,
          elevation: 0,
          centerTitle: false,
          title: Row(
            children: [
              SizedBox(width: 16),
              Expanded(
                child: Text(
                  book.title,
                  style: TextStyle(
                    fontSize: 30,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
      backgroundColor: Colors.black26,

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                color: Colors.black,
                padding: const EdgeInsets.all(8.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: book.coverUrl != null
                      ? Image.network(
                    book.coverUrl!,
                    height: 250,
                    width: 160,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        Icon(
                          Icons.book,
                          size: 120,
                          color: Colors.grey.shade400,
                        ),
                  )
                      : Icon(
                    Icons.book,
                    size: 120,
                    color: Colors.grey.shade400,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            Text(
              book.title,
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'By ${book.author}',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.white54,
              ),
            ),
            const SizedBox(height: 20),

            Card(
              color: Colors.black26,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 5,
              margin: const EdgeInsets.symmetric(vertical: 10),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Synopsis:',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white54 // Dusty Rose color for headings
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      book.description ?? 'No description available.',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white54,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  final movie = Movie(
                    title: book.title,
                    // Use the book title as the movie title for comparison
                    year: book.publishYear,
                    plot: book.description,
                  );
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          MovieBookComparisonScreen(
                            movie: movie,
                            book: book,
                          ),
                    ),
                  );
                },
                icon: Icon(Icons.compare_arrows, color: Colors.white),
                label: Text(
                  'Compare Movie & Book',
                  style: TextStyle(color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  padding: EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 8,
                ),
              ),
            ),
            const SizedBox(height: 20),

            Center(
              child: ElevatedButton(
                onPressed: () {
                  _showDownloadOptionsDialog(context, book.title);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  // Muted Sky Blue for download button
                  padding: EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 8,
                ),
                child: Text(
                  'Download Book',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDownloadOptionsDialog(BuildContext context, String bookTitle) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Download Book'),
          content: Text(
            'Would you like to visit the website to download "$bookTitle" in PDF or EPUB format?',
          ),
          actions: [
            TextButton(
              onPressed: () async {
                Navigator.pop(context);

                final baseUrl = 'https://annas-archive.org/search?q=';
                final searchQuery = Uri.encodeComponent(bookTitle.trim());
                final searchUrl = '$baseUrl$searchQuery';

                if (await canLaunchUrl(Uri.parse(searchUrl))) {
                  await launchUrl(Uri.parse(searchUrl),
                      mode: LaunchMode.externalApplication);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                          'Could not open website. Please try again later.'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              child: Text('Visit Link'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Cancel'),
            ),
          ],
        );
      },
    );
  }
}
