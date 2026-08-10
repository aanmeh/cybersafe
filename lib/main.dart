import 'package:flutter/material.dart';
import 'screens/home.dart';

void main() {
  runApp(CyberSafe());
}

class CyberSafe extends StatelessWidget {
  const CyberSafe({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "CyberSafe",
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}