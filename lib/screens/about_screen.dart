import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('О приложении')),
      body: const Padding(
        padding: EdgeInsets.all(24),
        child: Text(
          'EchoPlay — локальный аудиоплеер с поддержкой плейлистов, случайного воспроизведения и треков из файловой системы. Разработано с любовью ❤️',
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}
