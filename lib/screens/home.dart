import 'package:flutter/material.dart';
import 'password_checker.dart';
import 'url_analyzer.dart';
import 'lessons.dart';
import 'quiz.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("CyberSafe"),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            Text(
              "Stay Safe Online",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 30),

            ElevatedButton(
              child: Text("Password Checker"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PasswordChecker(),
                  ),
                );
              },
            ),
            SizedBox(height: 15),
            ElevatedButton(
              child: Text("URL Analyzer"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => URLAnalyzer(),
                  ),
                );
              },
            ),
            SizedBox(height: 15),
            ElevatedButton(
              child: Text("Cyber Lessons"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Lessons(),
                  ),
                );
              },
            ),
            SizedBox(height: 15),
            ElevatedButton(
              child: Text("Quiz"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Quiz(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}