import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:todo_app/theme/sign_in_theme.dart';

class ForgotPasswordLink extends StatelessWidget {
  const ForgotPasswordLink({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Forgot password?',
        textAlign: TextAlign.center,
        style: GoogleFonts.poppins(
          color: SignInTheme.primaryOrange,
          fontSize: 14,
          fontWeight: FontWeight.w400,
          decoration: TextDecoration.underline,
          decorationColor: SignInTheme.primaryOrange,
        ),
      ),
    );
  }
}
