import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GoalsMainTitle extends StatelessWidget {
  const GoalsMainTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Goals',
      style: GoogleFonts.playfairDisplay(
        color: Colors.black,
        fontSize: 36,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}
