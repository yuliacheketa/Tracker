import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DashboardGreeting extends StatelessWidget {
  const DashboardGreeting({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Hello, it’s Monday the 8th of April',
      style: GoogleFonts.poppins(
        color: Colors.black,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
    );
  }
}
