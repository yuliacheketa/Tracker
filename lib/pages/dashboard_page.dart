import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:todo_app/components/dashboard/dashboard_active_task_card.dart';
import 'package:todo_app/components/dashboard/dashboard_bottom_bar.dart';
import 'package:todo_app/components/dashboard/dashboard_completed_task_card.dart';
import 'package:todo_app/components/dashboard/dashboard_greeting.dart';
import 'package:todo_app/components/dashboard/dashboard_page_title.dart';
import 'package:todo_app/components/dashboard/dashboard_section_heading.dart';
import 'package:todo_app/routes/app_routes.dart';
import 'package:todo_app/theme/sign_in_theme.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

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
                                const DashboardPageTitle(),
                                const SizedBox(height: 27),
                                const DashboardGreeting(),
                                const SizedBox(height: 34),
                                const DashboardSectionHeading(title: 'Tasks'),
                                const SizedBox(height: 19),
                                DashboardActiveTaskCard(
                                  onTap: () {
                                    Navigator.of(
                                      context,
                                    ).pushNamed(AppRoutes.details);
                                  },
                                ),
                                const SizedBox(height: 28),
                                const DashboardSectionHeading(
                                  title: 'Completed tasks',
                                ),
                                const SizedBox(height: 14),
                                const DashboardCompletedTaskCard(
                                  title: 'Complete essay',
                                  subtitle:
                                      'Lorem ipsum dolor sit amet, consectetur adipiscing elit',
                                ),
                                const SizedBox(height: 20),
                                const DashboardCompletedTaskCard(
                                  title: 'Wish Frans a happy birthday',
                                  subtitle:
                                      'Lorem ipsum dolor sit amet, consectetur adipiscing elit',
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      DashboardBottomBar(
                        onLeftTap: () {
                          Navigator.of(
                            context,
                          ).pushReplacementNamed(AppRoutes.habitTracker);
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
