import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:todo_app/theme/sign_in_theme.dart';

class HabitTrackerTrackModeRow extends StatelessWidget {
  const HabitTrackerTrackModeRow({
    super.key,
    required this.label,
    required this.isOn,
  });

  final String label;
  final bool isOn;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              color: Colors.black,
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
          if (isOn)
            Container(
              width: 45,
              padding: const EdgeInsets.all(5),
              decoration: ShapeDecoration(
                color: SignInTheme.primaryOrange,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [_ToggleKnob(color: Colors.white)],
              ),
            )
          else
            Container(
              width: 45,
              padding: const EdgeInsets.all(5),
              decoration: ShapeDecoration(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                  side: const BorderSide(
                    width: 1,
                    color: SignInTheme.fieldHint,
                  ),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [_ToggleKnob(color: SignInTheme.primaryOrange)],
              ),
            ),
        ],
      ),
    );
  }
}

class _ToggleKnob extends StatelessWidget {
  const _ToggleKnob({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 15,
      height: 15,
      decoration: ShapeDecoration(color: color, shape: const OvalBorder()),
    );
  }
}
