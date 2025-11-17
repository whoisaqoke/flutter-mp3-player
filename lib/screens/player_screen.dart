import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import '../models/track_model.dart';
import '../services/audio_service.dart';

class PlayerScreen extends StatefulWidget {
  final TrackModel track;
  final AudioService audioService;

  const PlayerScreen({
    super.key,
    required this.track,
    required this.audioService,
  });

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  late Stream<Duration> _positionStream;
  late Stream<PlayerState> _playerStateStream;

  @override
  void initState() {
    super.initState();
    widget.audioService.loadTrack(widget.track);
    _positionStream = widget.audioService.positionStream;
    _playerStateStream = widget.audioService.playerStateStream;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.track.title)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.music_note, size: 100),
            const SizedBox(height: 20),
            Text(widget.track.artist, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 20),
            StreamBuilder<Duration>(
              stream: _positionStream,
              builder: (context, snapshot) {
                final position = snapshot.data ?? Duration.zero;
                final total = widget.audioService.duration ?? widget.track.duration;
                return Column(
                  children: [
                    Slider(
                      value: position.inSeconds.toDouble(),
                      max: total.inSeconds.toDouble(),
                      onChanged: (value) {
                        widget.audioService
                            .loadTrack(widget.track)
                            .then((_) => widget.audioService.seek(Duration(seconds: value.toInt())));

                      },
                    ),
                    Text('${_format(position)} / ${_format(total)}'),
                  ],
                );
              },
            ),
            const SizedBox(height: 20),
            StreamBuilder<PlayerState>(
              stream: _playerStateStream,
              builder: (context, snapshot) {
                final state = snapshot.data;
                final playing = state?.playing ?? false;
                return IconButton(
                  iconSize: 64,
                  icon: Icon(playing ? Icons.pause_circle : Icons.play_circle),
                  onPressed: () {
                    playing ? widget.audioService.pause() : widget.audioService.play();
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  String _format(Duration d) {
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}
