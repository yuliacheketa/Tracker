import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HabitTrackerMainTitle extends StatelessWidget {
  const HabitTrackerMainTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Habit tracker',
      style: GoogleFonts.playfairDisplay(
        color: Colors.black,
        fontSize: 36,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}
