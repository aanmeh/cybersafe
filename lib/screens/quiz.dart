
import 'package:flutter/material.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() => _QuizState();
}

class _QuizState extends State<Quiz> {
  int currentQuestion = 0;
  int score = 0;
  int? selectedAnswer;
  bool answered = false;

  final List<Map<String, dynamic>> questions = [
    {
      "question": "What is phishing?",
      "answers": [
        "A type of computer virus",
        "A trick used to steal information",
        "A way to make passwords stronger",
        "A type of firewall",
      ],
      "correct": 1,
    },
    {
      "question": "Which password is generally stronger?",
      "answers": [
        "password123",
        "myname2009",
        "qwerty",
        "A long unique passphrase",
      ],
      "correct": 3,
    },
    {
      "question": "What does 2FA provide?",
      "answers": [
        "A second layer of account verification",
        "A faster internet connection",
        "A stronger Wi-Fi signal",
        "A backup email address",
      ],
      "correct": 0,
    },
    {
      "question": "What should you do with a suspicious link?",
      "answers": [
        "Click it to see where it goes",
        "Send it to your friends",
        "Verify it before opening it",
        "Enter your password",
      ],
      "correct": 2,
    },
    {
      "question": "What is social engineering?",
      "answers": [
        "Building a social media website",
        "Manipulating people to obtain information or access",
        "Creating computer hardware",
        "Programming a social network",
      ],
      "correct": 1,
    },
  ];

  void selectAnswer(int answerIndex) {
    if (answered) {
      return;
    }

    setState(() {
      selectedAnswer = answerIndex;
      answered = true;

      if (answerIndex == questions[currentQuestion]["correct"]) {
        score++;
      }
    });
  }

  void nextQuestion() {
    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;
        selectedAnswer = null;
        answered = false;
      });
    } else {
      showResults();
    }
  }

  void showResults() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: const Text("Quiz Complete!"),
          content: Text(
            "You scored $score out of ${questions.length}.",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                restartQuiz();
              },
              child: const Text("Try Again"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text("Done"),
            ),
          ],
        );
      },
    );
  }

  void restartQuiz() {
    setState(() {
      currentQuestion = 0;
      score = 0;
      selectedAnswer = null;
      answered = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final question = questions[currentQuestion];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Cyber Quiz"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,

          children: [
            Text(
              "Question ${currentQuestion + 1} of ${questions.length}",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            LinearProgressIndicator(
              value: (currentQuestion + 1) / questions.length,
            ),

            const SizedBox(height: 30),

            Text(
              question["question"],
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            ...List.generate(
  question["answers"].length,
  (index) {
    bool isSelected = selectedAnswer == index;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),

      child: ElevatedButton(
  onPressed: () => selectAnswer(index),

  style: ElevatedButton.styleFrom(
    padding: const EdgeInsets.all(18),
    backgroundColor: isSelected
        ? Colors.blue
        : null,
  ),

  child: Align(
    alignment: Alignment.centerLeft,
    child: Text(
      question["answers"][index],
    ),
  ),
),
    );
  },
),

            const Spacer(),

            if (answered)
              ElevatedButton(
                onPressed: nextQuestion,
                child: Text(
                  currentQuestion == questions.length - 1
                      ? "Finish Quiz"
                      : "Next Question",
                ),
              ),
          ],
        ),
      ),
    );
  }
}

