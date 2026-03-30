import 'package:flutter/material.dart';
import 'package:todo_app/components/habit_tracker/habit_tracker_track_mode_row.dart';
import 'package:todo_app/theme/sign_in_theme.dart';

class HabitTrackerSettingsCard extends StatelessWidget {
  const HabitTrackerSettingsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 15),
      clipBehavior: Clip.antiAlias,
      decoration: ShapeDecoration(
        color: SignInTheme.fieldFill,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: const HabitTrackerTrackModeRow(
              label: 'Track daily',
              isOn: false,
            ),
          ),
          const SizedBox(height: 15),
          Container(
            width: double.infinity,
            height: 1,
            color: SignInTheme.fieldHint,
          ),
          const SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: const HabitTrackerTrackModeRow(
              label: 'Track weekly',
              isOn: true,
            ),
          ),
          const SizedBox(height: 15),
          Container(
            width: double.infinity,
            height: 1,
            color: SignInTheme.fieldHint,
          ),
          const SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: const HabitTrackerTrackModeRow(
              label: 'Track monthly',
              isOn: false,
            ),
          ),
        ],
      ),
    );
  }
}
