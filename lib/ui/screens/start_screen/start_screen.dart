import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../common/app_button.dart';

class StartScreen extends StatelessWidget {
  const StartScreen(this.onStartQuiz, {super.key});

  final void Function() onStartQuiz;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
              'assets/images/start-image.png',
            width: 300,
          ),
          Text(
              'From Colors to Countries – Test Your Flag Knowledge!',
            style: GoogleFonts.roboto(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 50,),
          AppButton(
            buttonText: 'Start Quiz',
            buttonIcon: Icons.arrow_right_alt_outlined,
            onTap: onStartQuiz,
          ),
        ],
      ),
    );
  }
}