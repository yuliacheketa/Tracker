import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:todo_app/components/register/register_header.dart';
import 'package:todo_app/components/sign_in/auth_rounded_field.dart';
import 'package:todo_app/components/sign_in/sign_in_primary_button.dart';
import 'package:todo_app/routes/app_routes.dart';
import 'package:todo_app/theme/sign_in_theme.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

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
                child: Align(
                  alignment: Alignment.topCenter,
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
                          const SizedBox(height: 21),
                          RegisterHeader(
                            onBack: () => Navigator.of(context).pop(),
                          ),
                          const SizedBox(height: 174),
                          const AuthRoundedField(hintText: 'Email adress'),
                          const SizedBox(height: 15),
                          const AuthRoundedField(hintText: 'Name'),
                          const SizedBox(height: 15),
                          const AuthRoundedField(hintText: 'Password'),
                          const SizedBox(height: 30),
                          SignInPrimaryButton(
                            label: 'Register',
                            onPressed: () {
                              Navigator.of(context).pushNamedAndRemoveUntil(
                                AppRoutes.home,
                                (route) => false,
                              );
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
