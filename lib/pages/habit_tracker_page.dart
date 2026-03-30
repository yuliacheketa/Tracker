import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:todo_app/components/dashboard/dashboard_bottom_bar.dart';
import 'package:todo_app/components/dashboard/dashboard_section_heading.dart';
import 'package:todo_app/components/habit_tracker/habit_tracker_main_title.dart';
import 'package:todo_app/components/habit_tracker/habit_tracker_progress_ring.dart';
import 'package:todo_app/components/habit_tracker/habit_tracker_settings_card.dart';
import 'package:todo_app/components/habit_tracker/habit_tracker_tagline.dart';
import 'package:todo_app/routes/app_routes.dart';
import 'package:todo_app/theme/sign_in_theme.dart';

class HabitTrackerPage extends StatelessWidget {
  const HabitTrackerPage({super.key});

  static const double _horizontalPadding = 15;
  static const double _frameWidth = 375;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SignInTheme.scaffoldBackground,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final frameW = math.min(_frameWidth, constraints.maxWidth);
            return Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: frameW),
                child: SizedBox(
                  width: frameW,
                  height: constraints.maxHeight,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: _horizontalPadding,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                const SizedBox(height: 21),
                                const HabitTrackerMainTitle(),
                                const SizedBox(height: 27),
                                const HabitTrackerTagline(),
                                const SizedBox(height: 51),
                                const Center(child: HabitTrackerProgressRing()),
                                const SizedBox(height: 30),
                                const DashboardSectionHeading(
                                  title: 'Tracker settings',
                                ),
                                const SizedBox(height: 14),
                                const HabitTrackerSettingsCard(),
                              ],
                            ),
                          ),
                        ),
                      ),
                      DashboardBottomBar(
                        onLeftTap: () {
                          Navigator.of(
                            context,
                          ).pushReplacementNamed(AppRoutes.home);
                        },
                        onRightTap: () {
                          Navigator.of(
                            context,
                          ).pushReplacementNamed(AppRoutes.goals);
                        },
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
