import 'package:flags/ui/screens/results_screen/components/question_number.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ResultsSummary extends StatelessWidget{
  const ResultsSummary(this.summaryData, {super.key});

  final List<Map<String, Object>> summaryData;

  @override
  Widget build(BuildContext context) {

    return SizedBox(
      height: 500,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: summaryData.map((data) {
            final bool isCorrect = data['user_answer'] == data['correct_answer'];
            final questionNumColor = isCorrect ? Colors.tealAccent[100] : Colors.redAccent[100];

            return Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                QuestionNumber(
                  ((data['question_index'] as int) + 1).toString(),
                  questionNumColor!,
                ),
                const SizedBox(width: 40,),
                Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                            data['question_text'] as String,
                          style: GoogleFonts.ubuntu(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold
                          ),
                        ),
                        const SizedBox(height: 10,),
                        Row(
                          children: [
                            Image.asset(
                              data['question_image'] as String,
                              width: 60,
                            ),
                            const SizedBox(width: 20,),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                    data['user_answer'] as String,
                                  style: GoogleFonts.ubuntu(
                                      color: Colors.cyanAccent[100],
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold
                                  ),
                                ),
                                Text(
                                    data['correct_answer'] as String,
                                  style: GoogleFonts.ubuntu(
                                      color: Colors.white70,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                        const SizedBox(height: 20,),
                      ],
                    )
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}
