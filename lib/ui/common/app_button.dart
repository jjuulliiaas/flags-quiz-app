import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.buttonText,
    required this.buttonIcon,
    required this.onTap
  });

  final String buttonText;
  final IconData buttonIcon;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onTap,
      label: Text(
        buttonText,
        style: GoogleFonts.roboto(
          color: Colors.tealAccent[100],
          fontSize: 15,
          fontWeight: FontWeight.bold
        ),
      ),
      icon: Icon(
        buttonIcon,
        color: Colors.tealAccent[100],
      ),
      iconAlignment: IconAlignment.end,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.transparent,
        side: const BorderSide(
          color: Colors.tealAccent,
        ),
      ),
    );
  }
}