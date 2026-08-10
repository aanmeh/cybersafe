import 'package:flutter/material.dart';

class LessonPage extends StatelessWidget {
  final String title;
  final String content;

  const LessonPage({super.key, required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Text(content, style: const TextStyle(fontSize: 18, height: 1.5)),
      ),
    );
  }
}
