import 'package:flutter/material.dart';

class URLAnalyzer extends StatefulWidget {
  const URLAnalyzer({super.key});

  @override
  State<URLAnalyzer> createState() => _URLAnalyzerState();
}

class _URLAnalyzerState extends State<URLAnalyzer> {
  final TextEditingController urlController = TextEditingController();

  int score = 0;
  String riskLevel = "";
  List<String> warnings = [];
  List<String> safeChecks = [];

  void analyzeURL() {
    String input = urlController.text.trim();

    warnings = [];
    safeChecks = [];
    score = 100;

    if (input.isEmpty) {
      setState(() {
        riskLevel = "Enter a URL first.";
      });
      return;
    }

    // Add protocol if the user didn't type one.
    String urlString = input;

    if (!urlString.startsWith("http://") &&
        !urlString.startsWith("https://")) {
      urlString = "https://$urlString";
    }

    Uri? uri;

    try {
      uri = Uri.parse(urlString);
    } catch (_) {
      setState(() {
        riskLevel = "Invalid URL";
        score = 0;
      });
      return;
    }

    // -------------------------
    // HTTPS CHECK
    // -------------------------

    if (uri.scheme == "https") {
      safeChecks.add("✓ Uses HTTPS");
    } else {
      score -= 25;
      warnings.add("⚠ Does not use HTTPS");
    }

    // -------------------------
    // IP ADDRESS CHECK
    // -------------------------

    final ipPattern = RegExp(
      r'^(\d{1,3}\.){3}\d{1,3}$',
    );

    if (ipPattern.hasMatch(uri.host)) {
      score -= 25;
      warnings.add("⚠ Uses an IP address instead of a domain name");
    } else {
      safeChecks.add("✓ Uses a domain name");
    }

    // -------------------------
    // @ SYMBOL CHECK
    // -------------------------

    if (input.contains("@")) {
      score -= 20;
      warnings.add("⚠ Contains an @ symbol");
    } else {
      safeChecks.add("✓ No @ symbol detected");
    }

    // -------------------------
    // PORT CHECK
    // -------------------------

    if (uri.hasPort) {
      if (uri.port == 80 || uri.port == 443) {
        safeChecks.add("✓ Uses a common web port");
      } else {
        score -= 15;
        warnings.add(
          "⚠ Uses an unusual port (${uri.port})",
        );
      }
    }

    // -------------------------
    // URL LENGTH CHECK
    // -------------------------

    if (input.length <= 75) {
      safeChecks.add("✓ Normal URL length");
    } else {
      score -= 15;
      warnings.add("⚠ URL is unusually long");
    }

    // -------------------------
    // SUBDOMAIN CHECK
    // -------------------------

    int subdomainCount = uri.host.split(".").length - 2;

    if (subdomainCount <= 2) {
      safeChecks.add("✓ Normal number of subdomains");
    } else {
      score -= 10;
      warnings.add("⚠ Contains many subdomains");
    }

    // -------------------------
    // SUSPICIOUS WORD CHECK
    // -------------------------

    List<String> suspiciousWords = [
      "login",
      "verify",
      "account",
      "secure",
      "password",
      "update",
      "confirm",
      "signin",
    ];

    List<String> foundWords = [];

    for (String word in suspiciousWords) {
      if (input.toLowerCase().contains(word)) {
        foundWords.add(word);
      }
    }

    if (foundWords.isNotEmpty) {
      score -= 10;

      warnings.add(
        "⚠ Contains security-related wording: "
        "${foundWords.join(", ")}",
      );
    } else {
      safeChecks.add(
        "✓ No common suspicious keywords detected",
      );
    }

    // -------------------------
    // SPECIAL CHARACTER CHECK
    // -------------------------

    int hyphenCount = "-".allMatches(uri.host).length;

    if (hyphenCount >= 3) {
      score -= 10;
      warnings.add(
        "⚠ Domain contains many hyphens",
      );
    }

    // -------------------------
    // FINAL SCORE
    // -------------------------

    if (score < 0) {
      score = 0;
    }

    if (score >= 80) {
      riskLevel = "LOW RISK";
    } else if (score >= 50) {
      riskLevel = "MEDIUM RISK";
    } else {
      riskLevel = "HIGH RISK";
    }

    setState(() {});
  }

  Color getRiskColor() {
  if (score >= 80) {
    return Colors.green;
  } else if (score >= 50) {
    return Colors.orange;
  } else {
    return Colors.red;
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("URL Analyzer"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,

          children: [
            const Text(
              "Check a website for common warning signs.",
              style: TextStyle(
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: urlController,

              decoration: const InputDecoration(
                labelText: "Website URL",
                hintText: "https://example.com",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: analyzeURL,
              child: const Text("Analyze URL"),
            ),

            const SizedBox(height: 30),

            if (riskLevel.isNotEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),

                  child: Column(
                  children: [
                    Text(
                      "$score/100",
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: getRiskColor(),
            ),
          ),

          const SizedBox(height: 10),

          Text(
            riskLevel,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: getRiskColor(),
            ),
          ),

          const SizedBox(height: 15),

          LinearProgressIndicator(
            value: score / 100,
            minHeight: 10,
          ),
        ],
      ),
    ),
  ),

            const SizedBox(height: 20),

            if (safeChecks.isNotEmpty)
              Text(
                safeChecks.join("\n"),
                style: const TextStyle(
                  fontSize: 16,
                ),
              ),

            const SizedBox(height: 20),

            if (warnings.isNotEmpty)
  Card(
    child: Padding(
      padding: const EdgeInsets.all(15),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const Text(
            "Warnings",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          ...warnings.map(
            (warning) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text(warning),
            ),
          ),
        ],
      ),
    ),
  ),
          ],
        ),
      ),
    );
  }
}