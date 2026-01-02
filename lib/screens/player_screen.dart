import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';

class PlayerScreen extends StatefulWidget {
  final dynamic audiobook;

  PlayerScreen({required this.audiobook});

  @override
  _PlayerScreenState createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  late AudioPlayer _audioPlayer;
  bool _isPlaying = false;
  Duration _currentPosition = Duration.zero;
  Duration _totalDuration = Duration.zero;

  @override
  void initState() {
    super.initState();
    _audioPlayer = AudioPlayer();
    _initializeAudio();

    _audioPlayer.positionStream.listen((position) {
      setState(() {
        _currentPosition = position;
      });
    });

    _audioPlayer.durationStream.listen((duration) {
      if (duration != null) {
        setState(() {
          _totalDuration = duration;
        });
      }
    });
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  Future<void> _initializeAudio() async {
    final identifier = widget.audiobook['identifier'];
    final audioUrl = 'https://archive.org/download/$identifier/${identifier}_64kb.mp3';
    try {
      await _audioPlayer.setUrl(audioUrl);
    } catch (e) {
      debugPrint('Audio initialization error: $e');
    }
  }

  Future<void> _togglePlayback() async {
    if (_isPlaying) {
      await _audioPlayer.pause();
    } else {
      bool isApiError = true;

      if (isApiError) {
        _showErrorDialog('Unable to play audio. The audio source is currently unavailable. Please try again later.');
      } else {
        try {
          await _audioPlayer.play();
        } catch (e) {
          debugPrint('Playback error: $e');
          _showErrorDialog('Unable to play audio. Please check your internet connection or try again later.');
        }
      }
    }
    setState(() {
      _isPlaying = !_isPlaying;
    });
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Error'),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('OK'),
            ),
          ],
        );
      },
    );
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '${duration.inHours > 0 ? '${twoDigits(duration.inHours)}:' : ''}$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.audiobook['title'] ?? 'Unknown Title';

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.white),
        title: Text(
          title,
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Center(
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: Colors.blueGrey[800],
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Icon(
                  Icons.audiotrack,
                  size: 100,
                  color: Colors.blueGrey[800],
                ),
              ),
            ),
          ),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Column(
            children: [
              Slider(
                value: _currentPosition.inSeconds.toDouble(),
                max: _totalDuration.inSeconds.toDouble(),
                onChanged: (value) async {
                  final position = Duration(seconds: value.toInt());
                  await _audioPlayer.seek(position);
                },
                activeColor: Colors.blueGrey[800],
                inactiveColor: Colors.grey,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _formatDuration(_currentPosition),
                      style: TextStyle(color: Colors.white),
                    ),
                    Text(
                      _formatDuration(_totalDuration),
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
            ],
          ),
          // Playback Controls
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: Icon(Icons.replay_10),
                iconSize: 36,
                color: Colors.white,
                onPressed: () async {
                  final newPosition = _currentPosition - Duration(seconds: 10);
                  await _audioPlayer.seek(newPosition > Duration.zero ? newPosition : Duration.zero);
                },
              ),
              SizedBox(width: 20),
              IconButton(
                icon: Icon(
                  _isPlaying ? Icons.pause_circle_filled : Icons.play_circle_filled,
                ),
                iconSize: 64,
                color: Colors.blueGrey[800],
                onPressed: _togglePlayback,
              ),
              SizedBox(width: 20),
              IconButton(
                icon: Icon(Icons.forward_10),
                iconSize: 36,
                color: Colors.white,
                onPressed: () async {
                  final newPosition = _currentPosition + Duration(seconds: 10);
                  await _audioPlayer.seek(newPosition < _totalDuration ? newPosition : _totalDuration);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
