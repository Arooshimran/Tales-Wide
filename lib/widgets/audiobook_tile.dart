import 'package:flutter/material.dart';
import 'package:booksappusinglibrivox/screens/audiobook_detail_screen.dart';

class AudiobookTile extends StatelessWidget {
  final dynamic audiobook;

  const AudiobookTile({required this.audiobook});

  @override
  Widget build(BuildContext context) {
    final identifier = audiobook['identifier'];
    final title = audiobook['title'] ?? 'Unknown Title';
    final creator = audiobook['creator'] ?? 'Unknown Creator';

    return Card(
      margin: EdgeInsets.symmetric(vertical: 10),
      child: ListTile(
        title: Text(title),
        subtitle: Text('By $creator'),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AudiobookDetailScreen(audiobook: audiobook),
            ),
          );
        },
      ),
    );
  }
}
