import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GoalsSubtitle extends StatelessWidget {
  const GoalsSubtitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Goals and milestones',
      style: GoogleFonts.poppins(
        color: Colors.black,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
    );
  }
}
