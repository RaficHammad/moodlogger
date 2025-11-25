import 'package:flutter/material.dart';

void main() {
  runApp(MoodLoggerApp());
}

class MoodLoggerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mood Logger',
      debugShowCheckedModeBanner: false,
      home: MoodPage(),
    );
  }
}

class MoodPage extends StatefulWidget {
  @override
  _MoodPageState createState() => _MoodPageState();
}

class _MoodPageState extends State<MoodPage> {
  String? selectedMood;
  final TextEditingController noteController = TextEditingController();

  final List<String> moods = [
    "😊 Happy",
    "😡 Angry",
    "😞 Sad",
    "😐 Neutral",
    "🤩 Excited",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Daily Mood Logger"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Select your current mood:",
              style: TextStyle(fontSize: 20),
            ),
            SizedBox(height: 15),
            Wrap(
              spacing: 10,
              children: moods.map((m) {
                return ChoiceChip(
                  label: Text(m),
                  selected: selectedMood == m,
                  onSelected: (selected) {
                    setState(() {
                      selectedMood = m;
                    });
                  },
                );
              }).toList(),
            ),
            SizedBox(height: 25),
            Text(
              "Optional: Add a note",
              style: TextStyle(fontSize: 18),
            ),
            TextField(
              controller: noteController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Example: Hard day at school…",
              ),
              maxLines: 2,
            ),
            Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                minimumSize: Size(double.infinity, 50),
              ),
              onPressed: () {
                if (selectedMood == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Please select a mood first")),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "Mood saved: $selectedMood\nNote: ${noteController.text}"
                      )
                    ),
                  );
                }
              },
              child: Text(
                "Save Mood",
                style: TextStyle(fontSize: 18),
              ),
            )
          ],
        ),
      ),
    );
  }
}
