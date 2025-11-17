class TrackModel {
  final String title;
  final String artist;
  final Duration duration;
  final String filePath;
  final List<String> tags;
  final int playCount;

  TrackModel({
    required this.title,
    required this.artist,
    required this.duration,
    required this.filePath,
    this.tags = const [],
    this.playCount = 0,
  });

  // Преобразование в Map для хранения в Hive
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'artist': artist,
      'duration': duration.inMilliseconds,
      'filePath': filePath,
      'tags': tags,
      'playCount': playCount,
    };
  }

  // Восстановление из Map
  factory TrackModel.fromMap(Map<String, dynamic> map) {
    return TrackModel(
      title: map['title'],
      artist: map['artist'],
      duration: Duration(milliseconds: map['duration']),
      filePath: map['filePath'],
      tags: List<String>.from(map['tags']),
      playCount: map['playCount'],
    );
  }
}
