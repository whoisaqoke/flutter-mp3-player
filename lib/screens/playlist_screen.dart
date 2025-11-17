import 'package:flutter/material.dart';

class PlaylistScreen extends StatelessWidget {
  const PlaylistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Плейлисты')),
      body: const Center(child: Text('Здесь будут ваши плейлисты')),
    );
  }
}
