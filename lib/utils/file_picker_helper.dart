import 'package:file_picker/file_picker.dart';

Future<String?> pickAudioFile() async {
  final result = await FilePicker.platform.pickFiles(
    type: FileType.custom,
    allowedExtensions: ['mp3', 'wav', 'aac'],
  );
  return result?.files.single.path;
}
