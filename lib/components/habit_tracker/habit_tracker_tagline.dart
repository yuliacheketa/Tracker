import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HabitTrackerTagline extends StatelessWidget {
  const HabitTrackerTagline({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Keep a track of your habits',
      style: GoogleFonts.poppins(
        color: Colors.black,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
    );
  }
}
