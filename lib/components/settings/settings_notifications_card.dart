import 'package:flutter/material.dart';
import 'package:todo_app/components/habit_tracker/habit_tracker_track_mode_row.dart';
import 'package:todo_app/theme/sign_in_theme.dart';

class SettingsNotificationsCard extends StatelessWidget {
  const SettingsNotificationsCard({super.key});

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
      child: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 15),
        child: HabitTrackerTrackModeRow(label: 'Notifications', isOn: true),
      ),
    );
  }
}
