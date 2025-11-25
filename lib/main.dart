import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(MoodLoggerApp());
}

class MoodLoggerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Quiz',
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: Colors.grey[50],
      ),
      home: MoodHomePage(),
    );
  }
}

class MoodHomePage extends StatefulWidget {
  @override
  _MoodHomePageState createState() => _MoodHomePageState();
}

class _MoodHomePageState extends State<MoodHomePage> {
  // Multiple quiz sets
  final List<List<Map<String, Object>>> quizSets = [
    [
      {'question': 'What is 2 + 2?', 'answers': ['3', '4', '5'], 'correct': '4'},
      {'question': 'Capital of France?', 'answers': ['Paris', 'London', 'Rome'], 'correct': 'Paris'},
      {'question': 'Programming language?', 'answers': ['Python', 'Snake', 'Lion'], 'correct': 'Python'},
    ],
    [
      {'question': 'What color do you get by mixing red and white?', 'answers': ['Pink', 'Purple', 'Orange'], 'correct': 'Pink'},
      {'question': 'Largest planet?', 'answers': ['Earth', 'Jupiter', 'Mars'], 'correct': 'Jupiter'},
      {'question': 'Fastest land animal?', 'answers': ['Cheetah', 'Lion', 'Tiger'], 'correct': 'Cheetah'},
    ],
    [
      {'question': '5 * 6 = ?', 'answers': ['11', '30', '56'], 'correct': '30'},
      {'question': 'H2O is?', 'answers': ['Oxygen', 'Water', 'Hydrogen'], 'correct': 'Water'},
      {'question': 'Which is a fruit?', 'answers': ['Carrot', 'Apple', 'Potato'], 'correct': 'Apple'},
    ],
  ];

  late List<Map<String, Object>> questions;
  int questionIndex = 0;
  int score = 0;
  bool answered = false;
  String feedback = '';

  @override
  void initState() {
    super.initState();
    _pickRandomQuiz();
  }

  void _pickRandomQuiz() {
    final random = Random();
    questions = quizSets[random.nextInt(quizSets.length)];
    questions.shuffle(); // shuffle questions for variety
    questionIndex = 0;
    score = 0;
    answered = false;
    feedback = '';
  }

  void answerQuestion(String answer) {
    setState(() {
      answered = true;
      if (answer == questions[questionIndex]['correct']) {
        score++;
        feedback = 'Correct ✅';
      } else {
        feedback = 'Wrong ❌';
      }
    });

    // Wait a moment and move to next question
    Future.delayed(Duration(seconds: 1), () {
      setState(() {
        questionIndex++;
        answered = false;
        feedback = '';
      });
    });
  }

  void resetQuiz() {
    setState(() {
      _pickRandomQuiz();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Mini Quiz")),
      body: questionIndex < questions.length
          ? Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Question ${questionIndex + 1} of ${questions.length}',
              style: TextStyle(fontSize: 18, color: Colors.grey[700]),
            ),
            SizedBox(height: 20),
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  questions[questionIndex]['question'] as String,
                  style: TextStyle(fontSize: 24),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            SizedBox(height: 20),
            ...((questions[questionIndex]['answers'] as List<String>)..shuffle())
                .map(
                  (answer) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: ElevatedButton(
                  onPressed: answered ? null : () => answerQuestion(answer),
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 50),
                    backgroundColor: Colors.green[400],
                  ),
                  child: Text(answer, style: TextStyle(fontSize: 18)),
                ),
              ),
            )
                .toList(),
            SizedBox(height: 10),
            Text(feedback, style: TextStyle(fontSize: 20)),
            SizedBox(height: 20),
            LinearProgressIndicator(
              value: (questionIndex + (answered ? 1 : 0)) / questions.length,
              backgroundColor: Colors.grey[300],
              color: Colors.green,
              minHeight: 8,
            ),
          ],
        ),
      )
          : Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Quiz Finished!\nYour score: $score/${questions.length}\n${(score / questions.length * 100).toStringAsFixed(0)}%',
              style: TextStyle(fontSize: 24),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: resetQuiz,
              style: ElevatedButton.styleFrom(
                minimumSize: Size(200, 50),
                backgroundColor: Colors.green[400],
              ),
              child: Text('Restart Quiz (New Questions)', style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}

