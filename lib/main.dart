import 'package:flutter/material.dart';
import 'models/track_model.dart';
import 'services/audio_service.dart';
import 'screens/player_screen.dart';
import 'screens/home_screen.dart'; // ← это важно
void main() {
  runApp(const EchoPlayApp());
}

class EchoPlayApp extends StatelessWidget {
  const EchoPlayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EchoPlay',
      theme: ThemeData.dark(),
      home: const HomeScreen(),
    );
  }
}



 /* @override
  Widget build(BuildContext context) {
    final track = TrackModel(
      title: 'Test Track',
      artist: 'Unknown Artist',
      duration: const Duration(minutes: 3, seconds: 42),
      filePath: 'assets/audio/Kai Angel feat. 9mice - Lipstick.mp3',
    );

    final audioService = AudioService();

    return Scaffold(
      appBar: AppBar(title: const Text('EchoPlay')),
      body: Center(
        child: ElevatedButton(
          child: const Text('▶️ Воспроизвести трек'),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => PlayerScreen(
                  track: track,
                  audioService: audioService,
                ),
              ),
            );
          },
        ),
      ),
    );
  }*/
