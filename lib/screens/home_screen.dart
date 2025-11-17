import 'package:flutter/material.dart';
import 'playlist_screen.dart';
import 'about_screen.dart';
import 'added_tracks_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('EchoPlay')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildButton(context, '🎵 Добавленные треки', const AddedTracksScreen()),
            const SizedBox(height: 16),
            _buildButton(context, '📁 Плейлисты', const PlaylistScreen()),
            const SizedBox(height: 16),
            _buildButton(context, 'ℹ️ О приложении', const AboutScreen()),
          ],
        ),
      ),
    );
  }

  Widget _buildButton(BuildContext context, String label, Widget screen) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => screen),
        ),
        child: Text(label),
      ),
    );
  }
}
