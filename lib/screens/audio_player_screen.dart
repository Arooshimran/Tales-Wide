import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PlayerScreen extends StatefulWidget {
  final String bookId;
  final int chapterId;

  PlayerScreen({required this.bookId, required this.chapterId});

  @override
  _PlayerScreenState createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  late AudioPlayer _audioPlayer;
  bool _isPlaying = false;
  Duration _currentPosition = Duration.zero;
  late int _lastPosition;
  double _speed = 1.0;  // Default speed

  @override
  void initState() {
    super.initState();
    _audioPlayer = AudioPlayer();
    _lastPosition = 0;
    _loadLastPosition();
  }

  Future<void> _loadLastPosition() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _lastPosition = prefs.getInt('lastPosition_book${widget.bookId}_chapter${widget.chapterId}') ?? 0;
    });

    await _audioPlayer.setAsset('assets/audio/book${widget.bookId}_chapter${widget.chapterId}.mp3');
    await _audioPlayer.seek(Duration(milliseconds: _lastPosition));
  }

  Future<void> _togglePlayPause() async {
    if (_isPlaying) {
      await _audioPlayer.pause();
    } else {
      await _audioPlayer.play();
    }

    setState(() {
      _isPlaying = !_isPlaying;
    });
  }

  void _updatePosition() {
    _audioPlayer.positionStream.listen((position) async {
      setState(() {
        _currentPosition = position;
      });

      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt('lastPosition_book${widget.bookId}_chapter${widget.chapterId}', position.inMilliseconds);
    });
  }

  // Function to change speed
  void _changeSpeed(double speed) {
    setState(() {
      _speed = speed;
      _audioPlayer.setSpeed(_speed);  // Apply the new speed to the player
    });
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _updatePosition();

    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        title: Text('Chapter ${widget.chapterId}'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Circular audiobook cover with a glow effect
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blueAccent.withOpacity(0.5),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                ),
                CircleAvatar(
                  radius: 90,
                  backgroundImage: AssetImage('assets/book${widget.bookId}_cover.jpg'),
                ),
              ],
            ),

            // Chapter title and description
            Column(
              children: [
                Text(
                  'Chapter ${widget.chapterId}',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Enjoy your audiobook!',
                  style: TextStyle(
                    color: Colors.grey[400],
                    fontSize: 16,
                  ),
                ),
              ],
            ),

            // Progress bar with current time and duration
            Column(
              children: [
                Slider(
                  activeColor: Color(0xFF78BAD1),
                  inactiveColor: Colors.grey,
                  value: _currentPosition.inMilliseconds.toDouble(),
                  min: 0,
                  max: _audioPlayer.duration?.inMilliseconds.toDouble() ?? 100,
                  onChanged: (value) {
                    _audioPlayer.seek(Duration(milliseconds: value.toInt()));
                  },
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "${_currentPosition.inMinutes}:${(_currentPosition.inSeconds % 60).toString().padLeft(2, '0')}",
                      style: TextStyle(color: Colors.grey[400]),
                    ),
                    Text(
                      "${(_audioPlayer.duration?.inMinutes ?? 0)}:${((_audioPlayer.duration?.inSeconds ?? 0) % 60).toString().padLeft(2, '0')}",
                      style: TextStyle(color: Colors.grey[400]),
                    ),
                  ],
                ),
              ],
            ),

            // Playback controls
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: Icon(Icons.skip_previous),
                  iconSize: 36,
                  color: Colors.white,
                  onPressed: () {
                    // Handle skip previous
                  },
                ),
                SizedBox(width: 20),
                GestureDetector(
                  onTap: _togglePlayPause,
                  child: CircleAvatar(
                    radius: 30,
                    backgroundColor: Color(0xFF78BAD1),
                    child: Icon(
                      _isPlaying ? Icons.pause : Icons.play_arrow,
                      size: 36,
                      color: Colors.white,
                    ),
                  ),
                ),
                SizedBox(width: 20),
                IconButton(
                  icon: Icon(Icons.skip_next),
                  iconSize: 36,
                  color: Colors.white,
                  onPressed: () {
                    // Handle skip next
                  },
                ),
              ],
            ),

            // Speed Control (1x, 1.5x, 2x)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: Icon(Icons.fast_rewind),
                  iconSize: 36,
                  color: Colors.white,
                  onPressed: () {
                    _changeSpeed(1.0);  // 1x speed
                  },
                ),
                IconButton(
                  icon: Icon(Icons.slow_motion_video),
                  iconSize: 36,
                  color: Colors.white,
                  onPressed: () {
                    _changeSpeed(1.5);  // 1.5x speed
                  },
                ),
                IconButton(
                  icon: Icon(Icons.fast_forward),
                  iconSize: 36,
                  color: Colors.white,
                  onPressed: () {
                    _changeSpeed(2.0);  // 2x speed
                  },
                ),
              ],
            ),

            // Additional options
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Icon(Icons.shuffle, color: Colors.grey[400]),
                Icon(Icons.repeat, color: Colors.grey[400]),
                Icon(Icons.favorite_border, color: Colors.grey[400]),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
