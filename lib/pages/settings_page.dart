import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:todo_app/components/dashboard/dashboard_bottom_bar.dart';
import 'package:todo_app/components/settings/settings_links_card.dart';
import 'package:todo_app/components/settings/settings_notifications_card.dart';
import 'package:todo_app/components/settings/settings_section_label.dart';
import 'package:todo_app/components/sign_in/sign_in_secondary_button.dart';
import 'package:todo_app/routes/app_routes.dart';
import 'package:todo_app/theme/sign_in_theme.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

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
                                const SizedBox(height: 36),
                                const SettingsSectionLabel(
                                  title: 'Notification Settings',
                                ),
                                const SizedBox(height: 16),
                                const SettingsNotificationsCard(),
                                const SizedBox(height: 26),
                                const SettingsSectionLabel(title: 'About'),
                                const SizedBox(height: 16),
                                const SettingsLinksCard(
                                  firstLine: 'Terms of service',
                                  secondLine: 'Privacy policy',
                                ),
                                const SizedBox(height: 26),
                                const SettingsSectionLabel(
                                  title: 'Feedback and Support',
                                ),
                                const SizedBox(height: 16),
                                const SettingsLinksCard(
                                  firstLine: 'Rate our app',
                                  secondLine: 'FAQs',
                                ),
                                const SizedBox(height: 26),
                                const SettingsSectionLabel(
                                  title: 'Account management',
                                ),
                                const SizedBox(height: 16),
                                const SettingsLinksCard(
                                  firstLine: 'Email adress & password',
                                  secondLine: 'Deactivate account',
                                ),
                                const SizedBox(height: 28),
                                SignInSecondaryButton(
                                  label: 'Log out',
                                  onPressed: () {
                                    Navigator.of(
                                      context,
                                    ).pushNamedAndRemoveUntil(
                                      AppRoutes.signIn,
                                      (route) => false,
                                    );
                                  },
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
                          ).pushReplacementNamed(AppRoutes.home);
                        },
                        onRightTap: () {
                          Navigator.of(
                            context,
                          ).pushReplacementNamed(AppRoutes.habitTracker);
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
