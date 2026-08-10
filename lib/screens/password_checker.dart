import 'package:flutter/material.dart';

class PasswordChecker extends StatefulWidget {
  const PasswordChecker({super.key});

  @override
  State<PasswordChecker> createState() => _PasswordCheckerState();
}

class _PasswordCheckerState extends State<PasswordChecker> {

  final TextEditingController passwordController =
      TextEditingController();

  String result = "";

  void checkPassword() {

    String password = passwordController.text;

    int score = 0;
    List<String> warnings = [];

    if (password.length >= 12) {
      score++;
    } else {
      warnings.add("Use at least 12 characters");
    }

    if (password.contains(RegExp(r'[A-Z]'))) {
      score++;
    } else {
      warnings.add("Add uppercase letters");
    }

    if (password.contains(RegExp(r'[a-z]'))) {
      score++;
    } else {
      warnings.add("Add lowercase letters");
    }

    if (password.contains(RegExp(r'[0-9]'))) {
      score++;
    } else {
      warnings.add("Add numbers");
    }

    if (password.contains(RegExp(r'[!@#$%^&*]'))) {
      score++;
    } else {
      warnings.add("Add special characters");
    }


    setState(() {

      result =
          "Security Score: $score/5\n\n" +
          (warnings.isEmpty
              ? "Strong password!"
              : warnings.join("\n"));

    });

  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("Password Checker"),
      ),

      body: Padding(

        padding: EdgeInsets.all(20),

        child: Column(

          children: [

            TextField(

              controller: passwordController,

              obscureText: true,

              decoration: InputDecoration(
                labelText: "Enter password",
                border: OutlineInputBorder(),
              ),

            ),

            SizedBox(height:20),


            ElevatedButton(

              onPressed: checkPassword,

              child: Text("Analyze"),

            ),


            SizedBox(height:30),


            Text(

              result,

              style: TextStyle(
                fontSize:18,
              ),

            ),

          ],

        ),

      ),

    );

  }
}