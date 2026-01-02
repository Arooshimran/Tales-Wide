import 'package:flutter/material.dart';
import 'package:booksappusinglibrivox/screens/audiobook_detail_screen.dart';
import 'package:booksappusinglibrivox/widgets/audiobook_tile.dart';
import 'package:booksappusinglibrivox/services/internet_archive_service.dart';

class AudiobookScreen extends StatefulWidget {
  @override
  _AudiobookScreenState createState() => _AudiobookScreenState();
}

class _AudiobookScreenState extends State<AudiobookScreen> {
  List<dynamic> _audiobooks = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchAudiobooks();
  }

  Future<void> _fetchAudiobooks() async {
    try {
      final results = await InternetArchiveService.fetchAudiobooks();
      setState(() {
        _audiobooks = results;
        _isLoading = false;
      });
    } catch (error) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error fetching audiobooks: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor:Colors.black,
        title: Text(
          'Audiobooks',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {
              showSearch(
                context: context,
                delegate: AudiobookSearchDelegate(
                  onSearch: _searchAudiobooks,
                ),
              );
            },
          ),
        ],
      ),
      backgroundColor: Colors.black54,
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: _audiobooks.length,
          itemBuilder: (context, index) {
            return AudiobookTile(audiobook: _audiobooks[index]);
          },
        ),
      ),
    );
  }

  Future<List<dynamic>> _searchAudiobooks(String query) async {
    if (query.isEmpty) {
      await _fetchAudiobooks(); // Reset to default audiobooks
      return _audiobooks;
    }

    try {
      return await InternetArchiveService.searchAudiobooks(query);
    } catch (error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error searching audiobooks: $error')),
      );
      return [];
    }
  }
}

// Custom search delegate
class AudiobookSearchDelegate extends SearchDelegate {
  final Future<List<dynamic>> Function(String) onSearch;

  AudiobookSearchDelegate({required this.onSearch});

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: Icon(Icons.clear),
        onPressed: () {
          query = '';
          showSuggestions(context);
        },
      ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.arrow_back),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return FutureBuilder<List<dynamic>>(
      future: onSearch(query),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return Center(child: Text('No audiobooks found.'));
        } else {
          final results = snapshot.data!;
          return ListView.builder(
            itemCount: results.length,
            itemBuilder: (context, index) {
              return AudiobookTile(audiobook: results[index]);
            },
          );
        }
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return Container(); // Optionally, add suggestions logic here
  }
}
