import 'package:flags/ui/screens/results_screen/results_screen.dart';
import 'package:flags/ui/screens/start_screen/start_screen.dart';
import 'package:flutter/material.dart';

import '../../data/questions.dart';
import '../screens/quiz_screen/quiz_screen.dart';

class Flags extends StatefulWidget {
  const Flags({super.key});

  @override
  State<Flags> createState() {
    return _FlagsState();
  }
}

class _FlagsState extends State<Flags> {
  List<String> selectedAnswers = [];
  var activeScreen = 'start-screen';

  void switchScreen() {
    setState(() {
      selectedAnswers = [];
      activeScreen = 'quiz_screen';
    });
  }

  void chooseAnswer(String answer) {
    selectedAnswers.add(answer);

    if(selectedAnswers.length == questions.length) {
      setState(() {
        activeScreen = 'results-screen';
      });
    }
  }

  void restartQuiz() {
    setState(() {
      selectedAnswers = [];
      activeScreen = 'start-screen';
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget screenWidget = StartScreen(switchScreen);

    if(activeScreen == 'quiz_screen') {
        screenWidget = QuizScreen(
            onSelectAnswer: chooseAnswer
        );
    }

    if(activeScreen == 'results-screen') {
      screenWidget = ResultsScreen(
        chosenAnswers: selectedAnswers,
          restartQuiz: restartQuiz
      );
    }



    return MaterialApp(
      home: Scaffold(
        body: Container(
          padding: const EdgeInsets.all(24.0),
          decoration: const BoxDecoration(
            gradient: RadialGradient(
                colors: [
                  Colors.teal,
                  Colors.blueGrey,
                ],
                radius: 0.8
            )
          ),
          child: screenWidget,
        ),
      ),
      debugShowCheckedModeBanner: false,
    );
  }
  
}