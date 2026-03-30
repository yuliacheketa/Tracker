import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:todo_app/components/dashboard/dashboard_bottom_bar.dart';
import 'package:todo_app/components/dashboard/dashboard_section_heading.dart';
import 'package:todo_app/components/goals/goals_accomplished_hint.dart';
import 'package:todo_app/components/goals/goals_main_title.dart';
import 'package:todo_app/components/goals/goals_milestone_card.dart';
import 'package:todo_app/components/goals/goals_subtitle.dart';
import 'package:todo_app/routes/app_routes.dart';
import 'package:todo_app/theme/sign_in_theme.dart';

class GoalsPage extends StatelessWidget {
  const GoalsPage({super.key});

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
                                const GoalsMainTitle(),
                                const SizedBox(height: 27),
                                const GoalsSubtitle(),
                                const SizedBox(height: 37),
                                const GoalsMilestoneCard(
                                  title: 'Run a marathon',
                                  description:
                                      'Lorem ipsum dolor sit amet, consectetur adipiscing elit',
                                ),
                                const SizedBox(height: 16),
                                const GoalsMilestoneCard(
                                  title: 'Read 10 books',
                                  description: 'Lorem ipsum dolor sit amet',
                                ),
                                const SizedBox(height: 24),
                                const DashboardSectionHeading(
                                  title: 'Accomplished goals',
                                ),
                                const SizedBox(height: 59),
                                const Center(child: GoalsAccomplishedHint()),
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
                          ).pushReplacementNamed(AppRoutes.settings);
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
