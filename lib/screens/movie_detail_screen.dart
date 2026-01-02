import 'package:flutter/material.dart';
import 'package:booksappusinglibrivox/models/movie.dart';
import 'package:url_launcher/url_launcher.dart';

class MovieDetailScreen extends StatelessWidget {
  final Movie movie;

  MovieDetailScreen({required this.movie});

  void _showDownloadBookDialog(BuildContext context, String movieTitle) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Watch Movie'),
          content: Text('Would you like to visit the website to explore viewing options for "$movieTitle"?'),
          actions: [
            TextButton(
              onPressed: () async {
                Navigator.pop(context);
                final baseUrl = 'https://fmovies.ps/search/';
                final normalizedQuery = movieTitle
                    .toLowerCase()
                    .replaceAll(RegExp(r'[^\w\s-]'), '')
                    .replaceAll(RegExp(r'\s+'), '-');
                final searchUrl = '$baseUrl$normalizedQuery';

                // Launch the URL
                if (await canLaunchUrl(Uri.parse(searchUrl))) {
                  await launchUrl(Uri.parse(searchUrl), mode: LaunchMode.externalApplication);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Could not open website. Please try again later.'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              child: Text('Visit Website'),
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

  @override
  Widget build(BuildContext context) {
    final movieTitle = movie.title ?? 'Unknown';

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(80.0),
        child: AppBar(
          title: Text(
            movieTitle,
            style: TextStyle(fontSize: 22, color: Colors.white),
          ),
          backgroundColor: Colors.black,
          elevation: 0,
          centerTitle: true,
        ),
      ),
      backgroundColor: Colors.black26,
      body: SingleChildScrollView(
        child: Padding(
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
                    child: movie.poster != null
                        ? Image.network(
                      movie.poster!,
                      width: 160,
                      height: 250,
                      fit: BoxFit.cover,
                    )
                        : Icon(Icons.movie, size: 200, color: Colors.grey.shade400),
                  ),
                ),
              ),
              SizedBox(height: 20),

              Text(
                movieTitle,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 10),

              Text(
                movie.year != null ? 'Year: ${movie.year}' : 'Year: N/A',
                style: TextStyle(
                  fontSize: 18,
                  color:Colors.white54, // Soft Sky Blue for the year
                ),
              ),
              SizedBox(height: 10),

              Text(
                movie.genre != null ? 'Genre: ${movie.genre}' : 'Genre: N/A',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white54, // Soft Sky Blue for genre
                ),
              ),
              SizedBox(height: 10),

              Text(
                movie.director != null ? 'Director: ${movie.director}' : 'Director: N/A',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white54, // Soft Sky Blue for director
                ),
              ),
              SizedBox(height: 20),

              Text(
                movie.plot != null && movie.plot!.isNotEmpty
                    ? 'Plot: ${movie.plot}'
                    : 'Plot: A thrilling story with a captivating screenplay, now brought to the big screen. Watch to see how it all unfolds.',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  height: 1.5,
                ),
              ),
              SizedBox(height: 20),

              Center(
                child: ElevatedButton(
                  onPressed: () {
                    _showDownloadBookDialog(context, movieTitle);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black, // Dusty Rose color for button
                    padding: EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 8,
                  ),
                  child: Text(
                    'Watch Movie',
                    style: TextStyle(color: Colors.white),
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
