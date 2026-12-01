import 'package:flutter/material.dart';

void main() => runApp(
  MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      body: Column(
        children: [
          ScoreCard(subject: "Flutter"),
          ScoreCard(subject: "Dart"),
          ScoreCard(subject: "React"),
        ],
      ),
    ),
  ),
);

class SubjectTitle extends StatelessWidget {
  final String subject;
  const SubjectTitle({super.key, required this.subject});

  @override
  Widget build(BuildContext context) {
    return Text(
      'My score in $subject',
      style: const TextStyle(fontSize: 30),
    );
  }
}

class ScoreCard extends StatefulWidget {
  final String subject;
  const ScoreCard({super.key, required this.subject});

  @override
  State<ScoreCard> createState() => _ScoreCardState();
}

class _ScoreCardState extends State<ScoreCard> {
  int progress = 0;

  void addOne() {
    setState(() {
      if (progress >= 10) {
        progress = 0;
      } else {
        progress++;
      }
    });
  }

  void removeOne() {
    setState(() {
      if (progress <= 0) {
        progress = 0;
      } else {
        progress--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color.fromARGB(255, 188, 238, 190),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              SubjectTitle(subject: widget.subject),
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(onPressed: removeOne, icon: Icon(Icons.remove)),
                    IconButton(onPressed: addOne, icon: Icon(Icons.add)),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  decoration: BoxDecoration(color: Colors.grey),

                  child: LinearProgressIndicator(
                    value: progress / 10,
                    backgroundColor: Colors.grey,
                    minHeight: 20,
                    valueColor: AlwaysStoppedAnimation(Colors.green),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
