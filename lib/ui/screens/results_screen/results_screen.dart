import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../data/questions.dart';
import '../../common/app_button.dart';
import 'components/summary.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({
    super.key,
    required this.chosenAnswers,
    required this.restartQuiz
  });

  final List<String> chosenAnswers;
  final void Function() restartQuiz;

  List<Map<String, Object>> getSummaryData() {
    final List<Map<String, Object>> summary = [];

    for (int i = 0; i < questions.length; i++) {
      summary.add({
        'question_index': i,
        'question_text': questions[i].text,
        'question_image': questions[i].imagePath,
        'correct_answer': questions[i].answers[0],
        'user_answer': chosenAnswers[i]
      });
    }

    return summary;
  }

  @override
  Widget build(BuildContext context) {
    final summaryData = getSummaryData();
    final totalQuestionsCount = questions.length;
    final correctQuestionsCount = summaryData.where((data) {
      return data['user_answer'] == data['correct_answer'];
    }).length;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
              'Congratulations!\n You have $correctQuestionsCount correct from $totalQuestionsCount answers!',
            textAlign: TextAlign.center,
            style: GoogleFonts.ubuntu(
              color: Colors.tealAccent,
              fontSize: 18,
              fontWeight: FontWeight.w900
            ),
          ),
          const SizedBox(height: 50,),
          ResultsSummary(summaryData),
          const SizedBox(height: 30,),
          AppButton(
            buttonText: 'Restart Quiz',
            buttonIcon: Icons.settings_backup_restore_sharp,
            onTap: restartQuiz,
          ),
        ],
      ),
    );
  }
}