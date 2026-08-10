
import 'package:flutter/material.dart';
import 'lesson_page.dart';

class Lessons extends StatelessWidget {
  const Lessons({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cyber Lessons"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            "Learn how to protect yourself online.",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          LessonCard(
            title: "Phishing",
            description:
                "Learn how attackers use fake messages and websites.",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const LessonPage(
                    title: "Phishing",
                    content: """
Phishing is a type of cyberattack where someone pretends to be a trustworthy person or organization to trick you into giving up information or clicking a malicious link.

Common warning signs:

• Unexpected messages asking you to act quickly
• Links going to unfamiliar websites
• Requests for passwords or sensitive information
• Spelling or grammar that seems unusual
• Messages claiming your account will be locked

How to protect yourself:

• Don't click suspicious links
• Check the sender carefully
• Visit websites directly instead of using unexpected links
• Never give someone your password through a message
• When in doubt, verify the request through another method
""",
                  ),
                ),
              );
            },
          ),

          LessonCard(
            title: "Password Safety",
            description:
                "Learn how to create and protect strong passwords.",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const LessonPage(
                    title: "Password Safety",
                    content: """
Strong passwords are one of the simplest ways to protect your online accounts.

Good password practices:

• Use long passwords or passphrases
• Use different passwords for different accounts
• Avoid names, birthdays, and other easy-to-guess information
• Consider using a trusted password manager
• Never share your passwords with other people

A strong password should be difficult for someone else to guess, even if they know information about you.
""",
                  ),
                ),
              );
            },
          ),

          LessonCard(
            title: "Social Engineering",
            description:
                "Learn how attackers manipulate people.",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const LessonPage(
                    title: "Social Engineering",
                    content: """
Social engineering is when attackers manipulate people into revealing information or taking an unsafe action.

Attackers may pretend to be:

• A teacher or school administrator
• A friend or family member
• A company representative
• A technical support employee

Common warning signs:

• Pressure to act immediately
• Requests for passwords or private information
• Unusual requests from someone you know
• Attempts to bypass normal procedures

The best defense is to slow down and independently verify unusual requests.
""",
                  ),
                ),
              );
            },
          ),

          LessonCard(
            title: "Two-Factor Authentication",
            description:
                "Learn why 2FA makes accounts safer.",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const LessonPage(
                    title: "Two-Factor Authentication",
                    content: """
Two-factor authentication, or 2FA, adds another layer of protection to an account.

Instead of relying only on a password, 2FA requires another form of verification.

Examples include:

• An authentication app
• A security key
• A verification code

Why it matters:

Even if someone obtains your password, they may still be unable to access your account without the second factor.

Whenever an account supports a strong form of two-factor authentication, consider enabling it.
""",
                  ),
                ),
              );
            },
          ),

          LessonCard(
            title: "Digital Footprints",
            description:
                "Learn what information you leave online.",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const LessonPage(
                    title: "Digital Footprints",
                    content: """
A digital footprint is the information you leave behind when you use the internet.

This can include:

• Social media posts
• Photos and videos
• Comments
• Accounts you create
• Information shared on websites

Why it matters:

Information posted online can sometimes remain accessible for a long time and may be seen by people you did not expect.

Good habits:

• Think before posting
• Review privacy settings
• Avoid sharing unnecessary personal information
• Be careful about what you share publicly
• Remember that deleting something does not always mean it has disappeared completely
""",
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class LessonCard extends StatelessWidget {
  final String title;
  final String description;
  final VoidCallback onTap;

  const LessonCard({
    super.key,
    required this.title,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),

        title: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(description),
        ),

        trailing: const Icon(Icons.arrow_forward),

        onTap: onTap,
      ),
    );
  }
}

