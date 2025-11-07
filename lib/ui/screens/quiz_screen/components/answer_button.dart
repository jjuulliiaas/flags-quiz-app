import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AnswerButton extends StatelessWidget {
  const AnswerButton({
    super.key,
    required this.answerText,
    required this.onTap
  });

  final String answerText;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.tealAccent[100],
        side: const BorderSide(
          color: Colors.blueGrey,
        ),
      ),
      child: Text(
        answerText,
        style: GoogleFonts.roboto(
            color: Colors.blueGrey,
            fontSize: 16,
            fontWeight: FontWeight.bold
        ),
      ),
    );
  }
}