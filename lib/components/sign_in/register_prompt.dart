import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RegisterPrompt extends StatelessWidget {
  const RegisterPrompt({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Don’t have an account?',
      textAlign: TextAlign.center,
      style: GoogleFonts.poppins(
        color: Colors.black,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
    );
  }
}
