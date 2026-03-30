import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DashboardPageTitle extends StatelessWidget {
  const DashboardPageTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Dashboard',
      style: GoogleFonts.playfairDisplay(
        color: Colors.black,
        fontSize: 36,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}
