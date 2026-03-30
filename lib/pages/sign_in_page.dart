import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:todo_app/components/sign_in/auth_rounded_field.dart';
import 'package:todo_app/components/sign_in/forgot_password_link.dart';
import 'package:todo_app/components/sign_in/register_prompt.dart';
import 'package:todo_app/components/sign_in/sign_in_primary_button.dart';
import 'package:todo_app/components/sign_in/sign_in_screen_title.dart';
import 'package:todo_app/components/sign_in/sign_in_secondary_button.dart';
import 'package:todo_app/routes/app_routes.dart';
import 'package:todo_app/theme/sign_in_theme.dart';

class SignInPage extends StatelessWidget {
  const SignInPage({super.key});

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
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: frameW),
                    child: Container(
                      width: frameW,
                      clipBehavior: Clip.antiAlias,
                      decoration: const BoxDecoration(
                        color: SignInTheme.scaffoldBackground,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: _horizontalPadding,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SizedBox(height: 48),
                          const SignInScreenTitle(),
                          const SizedBox(height: 42),
                          const AuthRoundedField(hintText: 'Email adress'),
                          const SizedBox(height: 15),
                          const AuthRoundedField(hintText: 'Password'),
                          const SizedBox(height: 30),
                          SignInPrimaryButton(
                            label: 'Sign in',
                            onPressed: () {
                              Navigator.of(context).pushNamedAndRemoveUntil(
                                AppRoutes.home,
                                (route) => false,
                              );
                            },
                          ),
                          const SizedBox(height: 16),
                          const ForgotPasswordLink(),
                          const SizedBox(height: 48),
                          const RegisterPrompt(),
                          const SizedBox(height: 12),
                          SignInSecondaryButton(
                            label: 'Register',
                            onPressed: () {
                              Navigator.of(
                                context,
                              ).pushNamed(AppRoutes.register);
                            },
                          ),
                          const SizedBox(height: 32),
                        ],
                      ),
                    ),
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
