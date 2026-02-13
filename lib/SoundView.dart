import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

class Soundview extends StatefulWidget {
  const Soundview({super.key});

  @override
  State<Soundview> createState() {
    return _SoundState();
  }
}

class _SoundState extends State<Soundview> {
  String soundName = "";
  int currentSoundIndex = 0;
  bool isPlaying = false;
  final AudioPlayer _audioPlayer = AudioPlayer();

  final List<Map<String, String>> sounds = [
    {"name": "Sound 1", "path": "sounds/sound1.mp3"},
    {"name": "Sound 2", "path": "sounds/sound2.mp3"},
    {"name": "Sound 3", "path": "sounds/sound3.mp3"},
  ];

  final List<String> favoritSounds = [];
  @override
  void initState() {
    super.initState();
    _audioPlayer.onPlayerComplete.listen((_) {
      setState(() {
        isPlaying = false;
        soundName = "Stopped";
      });
    });

    soundName = "Init Play sound !";
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  void toggleFavorite(String name) {
    setState(() {
      if (favoritSounds.contains(name)) {
        favoritSounds.remove(name);
      } else {
        favoritSounds.add(name);
      }
    });
  }

  Future<void> playSound() async {
    if (isPlaying) {
      await _audioPlayer.pause();
      setState(() {
        isPlaying = false;
        soundName = "Paused";
      });
    } else {
      await _audioPlayer.play(AssetSource(sounds[currentSoundIndex]["path"]!));
      setState(() {
        isPlaying = true;
        soundName = "Playing: ${sounds[currentSoundIndex]["name"]}";
      });
    }
  }

  Future<void> nextSound() async {
    await _audioPlayer.stop();
    setState(() {
      isPlaying = false;
      currentSoundIndex = (currentSoundIndex + 1) % sounds.length;
      soundName = sounds[currentSoundIndex]["name"]!;
    });
    playSound();
  }

  Future<void> previousSound() async {
    await _audioPlayer.stop();
    setState(() {
      isPlaying = false;
      currentSoundIndex =
          (currentSoundIndex - 1 + sounds.length) % sounds.length;
      soundName = sounds[currentSoundIndex]["name"]!;
    });
    playSound();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 150),
        //image
        const Image(image: AssetImage("assets/apple.png"), width: 400),
        const SizedBox(height: 200),
        Text('${this.soundName}', style: TextStyle(fontSize: 20)),
        // manipulator
        _SoundButtons(
          onPlay: playSound,
          onNext: nextSound,
          onPrevious: previousSound,
          isPlaying: isPlaying,
        ),
        SizedBox(height: 30),
        ElevatedButton(
          onPressed: () => toggleFavorite(sounds[currentSoundIndex]["name"]!),
          child: Row(
            children: [
              Icon(
                Icons.favorite,
                color:
                    favoritSounds.contains(sounds[currentSoundIndex]["name"]!)
                    ? Colors.red
                    : Colors.grey,
              ),
              Text(
                favoritSounds.contains(sounds[currentSoundIndex]["name"]!)
                    ? "Remove from Favorites"
                    : "Add to Favorites",
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SoundButtons extends StatelessWidget {
  final VoidCallback? onPlay;
  final VoidCallback? onNext;
  final VoidCallback? onPrevious;
  final bool? isPlaying;
  const _SoundButtons({
    super.key,
    this.onPlay,
    this.onNext,
    this.onPrevious,
    this.isPlaying,
  });

  @override
  Widget build(BuildContext context) {
    final ButtonStyle buttunStyle = ElevatedButton.styleFrom(
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white,
      iconSize: 30,
      textStyle: const TextStyle(fontSize: 16),
    );
    return Column(
      children: [
        const SizedBox(height: 30),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              style: buttunStyle,
              onPressed: onPrevious,
              child: const Icon(Icons.arrow_left),
            ),
            const SizedBox(width: 20),
            ElevatedButton(
              style: buttunStyle,
              onPressed: onPlay,
              child: Icon(isPlaying == true ? Icons.pause : Icons.play_arrow),
            ),
            const SizedBox(width: 20),
            ElevatedButton(
              style: buttunStyle,
              onPressed: onNext,
              child: const Icon(Icons.arrow_right),
            ),
          ],
        ),
      ],
    );
  }
}
