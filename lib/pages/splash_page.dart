import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:todo_app/components/sign_in/sign_in_secondary_button.dart';
import 'package:todo_app/routes/app_routes.dart';
import 'package:todo_app/theme/sign_in_theme.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 2), _goToSignIn);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _goToSignIn() {
    if (!mounted) {
      return;
    }
    _timer?.cancel();
    Navigator.of(context).pushReplacementNamed(AppRoutes.signIn);
  }

  void _goToRegister() {
    if (!mounted) {
      return;
    }
    _timer?.cancel();
    Navigator.of(context).pushReplacementNamed(AppRoutes.register);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SignInTheme.scaffoldBackground,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Todo',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.playfairDisplay(
                    color: Colors.black,
                    fontSize: 36,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 24),
                SignInSecondaryButton(
                  label: 'Sign up',
                  onPressed: _goToRegister,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
