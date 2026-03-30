import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SignInScreenTitle extends StatelessWidget {
  const SignInScreenTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Sign in',
      textAlign: TextAlign.center,
      style: GoogleFonts.playfairDisplay(
        color: Colors.black,
        fontSize: 36,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}
