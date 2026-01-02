import 'package:flutter/material.dart';
import 'package:booksappusinglibrivox/screens/player_screen.dart';

class AudiobookDetailScreen extends StatelessWidget {
  final dynamic audiobook;

  AudiobookDetailScreen({required this.audiobook});

  @override
  Widget build(BuildContext context) {
    final title = audiobook['title'] ?? 'Unknown Title';
    final creator = audiobook['creator'] ?? 'Unknown Creator';
    final description = audiobook['description'] ??
        'This audiobook is a wonderful journey through fascinating topics. Enjoy listening to captivating stories and educational content. Perfect for all audiobook lovers!';

    return Scaffold(
      appBar: AppBar(
        title: Text(title,style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.black,
      ),
      backgroundColor: Colors.black87,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Center(
              child: Icon(
                Icons.audiotrack,
                size: 150,
                color: Colors.white54,
              ),
            ),
            SizedBox(height: 16),

            Text(
              title,
              style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8),
            Text(
              'By $creator',
              style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey[700],
                  fontStyle: FontStyle.italic
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16),

            Text(
              'Description:',
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white
              ),
            ),
            SizedBox(height: 8),
            Text(
              description,
              style: TextStyle(
                fontSize: 16,
                color: Colors.white54,
                height: 1.5,
              ),
            ),
            SizedBox(height: 20),

            Center(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black26,
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PlayerScreen(audiobook: audiobook),
                    ),
                  );
                },
                icon: Icon(Icons.play_arrow,color: Colors.white,),
                label: Text(
                  'Play',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
