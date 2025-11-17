import 'package:just_audio/just_audio.dart';
import 'package:echoplay/models/track_model.dart';

class AudioService {
  final AudioPlayer _player = AudioPlayer();
  TrackModel? _currentTrack;

  Future<void> loadTrack(TrackModel track) async {
    _currentTrack = track;
    await _player.setFilePath(track.filePath);
  }

  Future<void> play() async {
    await _player.play();
  }

  Future<void> pause() async {
    await _player.pause();
  }

  Future<void> stop() async {
    await _player.stop();
  }
  Future<void> seek(Duration position) async {
    await _player.seek(position);
  }
  Stream<Duration> get positionStream => _player.positionStream;
  Stream<PlayerState> get playerStateStream => _player.playerStateStream;

  Duration? get duration => _player.duration;
  Duration get position => _player.position;

  void dispose() {
    _player.dispose();
  }
}
