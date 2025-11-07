import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestionNumber extends StatelessWidget{
  const QuestionNumber(this.text, this.color, {super.key,});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(90)
      ),
      child: Text(
          text,
        textAlign: TextAlign.center,
        style: GoogleFonts.ubuntu(
          color: Colors.black,
          fontSize: 16,
          fontWeight: FontWeight.bold
        ),
      ),
    );
  }
}