# 🛡️ CyberSafe

### A Student-Focused Cybersecurity Education & Safety App

CyberSafe is a Flutter-based mobile and web application designed to help students develop practical cybersecurity skills and recognize common online threats.

The app combines **interactive security tools, educational lessons, and knowledge-based quizzes** into one platform.

---

## 🎯 Why CyberSafe?

Cybersecurity affects everyone, but many students don't receive practical education about staying safe online.

CyberSafe focuses on simple, understandable tools that help users learn how to:

* Recognize suspicious links
* Create stronger passwords
* Identify phishing attempts
* Understand social engineering
* Protect online accounts
* Think critically about information shared online

The goal is not just to tell users what is dangerous, but to **teach them why** something may be risky.

---

## 🚀 Features

### 🔐 Password Checker

Analyzes passwords and provides feedback on password strength.

The checker helps users understand:

* Password length
* Complexity
* Common password weaknesses
* Ways to create stronger passwords

---

### 🔎 URL Analyzer

Analyzes the structure of a URL for common security warning signs.

CyberSafe currently checks for:

* HTTPS usage
* IP addresses used instead of domain names
* Unusual ports
* Suspicious security-related keywords
* Excessive subdomains
* Unusually long URLs
* Suspicious domain structures

The analyzer produces a **0–100 security score** and explains the indicators that affected the result.

> CyberSafe does not automatically visit the website being analyzed.

---

### 📚 Cybersecurity Lessons

Interactive educational content covering fundamental cybersecurity concepts.

Current lessons include:

* **Phishing**
* **Password Safety**
* **Social Engineering**
* **Two-Factor Authentication**
* **Digital Footprints**

Each lesson explains the concept, common warning signs, and practical ways users can protect themselves.

---

### 🧠 Cybersecurity Quiz

An interactive quiz designed to test knowledge of cybersecurity concepts covered throughout the app.

The quiz includes:

* Multiple-choice questions
* Immediate answer selection
* Progress tracking
* Score calculation
* Retry functionality

---

## 🛠️ Technology

CyberSafe is built using:

| Technology          | Purpose               |
| ------------------- | --------------------- |
| **Flutter**         | Application framework |
| **Dart**            | Programming language  |
| **Material Design** | User interface        |
| **Git & GitHub**    | Version control       |
| **Local logic**     | Security analysis     |

CyberSafe is designed to function **without AI APIs or paid external services**.

---

## 📱 Application Structure

```text
CyberSafe
│
├── 🔐 Password Checker
│
├── 🔎 URL Analyzer
│
├── 📚 Cyber Lessons
│   ├── Phishing
│   ├── Password Safety
│   ├── Social Engineering
│   ├── Two-Factor Authentication
│   └── Digital Footprints
│
└── 🧠 Cyber Quiz
```

---

## 📂 Project Structure

```text
lib/
├── main.dart
│
└── screens/
    ├── home.dart
    ├── password_checker.dart
    ├── url_analyzer.dart
    ├── lessons.dart
    ├── lesson_page.dart
    └── quiz.dart
```

---

## 🔒 Security Philosophy

CyberSafe is designed around an important principle:

> **Security tools should educate users, not simply label something as safe or unsafe.**

For example, the URL Analyzer does not claim that a URL is definitely malicious based on one characteristic. Instead, it looks for multiple structural indicators and explains why they may increase risk.

The application does not require users to submit passwords or visit suspicious websites during analysis.

---

## 🧪 Current Development Status

CyberSafe is currently in active development.

### Completed

* [x] Flutter application setup
* [x] Home screen
* [x] Password Checker
* [x] URL Analyzer
* [x] URL risk scoring
* [x] Cybersecurity lesson system
* [x] Five educational lessons
* [x] Interactive cybersecurity quiz
* [x] GitHub project setup

### In Progress

* [ ] Improved quiz feedback
* [ ] Improved URL risk analysis
* [ ] Password strength visualization
* [ ] UI redesign
* [ ] Progress tracking
* [ ] Additional cybersecurity content

---

## 🔮 Future Development

Planned improvements include:

### Security Analysis

* More advanced URL heuristics
* Domain reputation checks
* Additional phishing indicators
* Improved risk scoring

### Education

* More cybersecurity lessons
* Interactive examples
* Lesson completion tracking
* Difficulty levels

### Gamification

* Cybersecurity knowledge score
* Quiz history
* Achievements
* Progress dashboard

### User Experience

* Improved accessibility
* Consistent visual design
* Dark mode
* Mobile optimization

---

## ⚠️ Disclaimer

CyberSafe is an **educational cybersecurity project**.

Its security checks are based on heuristics and should not be considered definitive evidence that a URL, password, or website is safe or malicious.

Users should not rely on CyberSafe as a replacement for professional security software or security expertise.

---

## 👩‍💻 About the Project

CyberSafe was developed as a student cybersecurity project focused on combining **software development, cybersecurity education, and practical security awareness**.

The project is intended to demonstrate skills in:

* Python/Dart-style programming concepts
* Flutter application development
* Cybersecurity fundamentals
* User interface design
* Security-focused problem solving
* Git and GitHub version control

---

## 📜 License

This project is currently available for educational and portfolio purposes.
