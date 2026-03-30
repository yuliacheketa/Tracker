import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:todo_app/theme/sign_in_theme.dart';

class GoalsAccomplishedHint extends StatelessWidget {
  const GoalsAccomplishedHint({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'See your accomplished goals here',
      textAlign: TextAlign.center,
      style: GoogleFonts.poppins(
        color: SignInTheme.fieldHint,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
    );
  }
}
