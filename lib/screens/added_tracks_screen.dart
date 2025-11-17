import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../models/track_model.dart';
import '../services/audio_service.dart';
import 'player_screen.dart';

class AddedTracksScreen extends StatefulWidget {
  const AddedTracksScreen({super.key});

  @override
  State<AddedTracksScreen> createState() => _AddedTracksScreenState();
}

class _AddedTracksScreenState extends State<AddedTracksScreen> {
  final List<TrackModel> _tracks = [];

  Future<void> _addTrack() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['mp3', 'wav', 'aac'],
    );

    if (result != null && result.files.isNotEmpty && result.files.single.path != null) {
      final path = result.files.single.path!;


      final name = result.files.single.name;

      final newTrack = TrackModel(
        title: name,
        artist: 'Неизвестный',
        duration: const Duration(minutes: 3),
        filePath: path,
      );

      setState(() {
        _tracks.add(newTrack);
        print('Добавлен трек: ${newTrack.title}');
      });
    } else {
      print('Файл не выбран или путь отсутствует');
    }
  }

  void _playTrack(TrackModel track) {
    final audioService = AudioService();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PlayerScreen(
          track: track,
          audioService: audioService,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    print('AddedTracksScreen построен');

    return Scaffold(
      appBar: AppBar(title: const Text('Добавленные треки')),
      body: Column(
        children: [
          ElevatedButton.icon(
            icon: const Icon(Icons.add),
            label: const Text('Добавить трек'),
            onPressed: _addTrack,
          ),
          Expanded(
            child: _tracks.isEmpty
                ? const Center(child: Text('Нет добавленных треков'))
                : ListView.builder(
              itemCount: _tracks.length,
              itemBuilder: (context, index) {
                final track = _tracks[index];
                return ListTile(
                  title: Text(track.title),
                  subtitle: Text(track.artist),
                  onTap: () => _playTrack(track),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

}
