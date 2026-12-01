import 'package:flutter/material.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'welcome/welcome_screen.dart';
import 'questions/question_screen.dart';
import 'result/result_screen.dart';

enum QuizScreen {
  welcome,
  question,
  result,
}

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({super.key, required this.quizService});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  void onStartPressed() {
    // todo: Navigate to the question screen
  }

  void onAnswerSelected(String answer) {
    // todo: Navigate to the next question
  }

  void onReStartPressed() {
    // todo: Navigate to the welcome screen
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Center(
          // Temporary welcome screen !! To be updated
          child: WelcomeScreen(
            title: widget.quizService.quiz.title,
            onStartPresssed: onStartPressed,
          ),
        ),
      ),
    );
  }
}
