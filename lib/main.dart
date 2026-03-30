import 'package:flutter/material.dart';
import 'package:todo_app/pages/dashboard_page.dart';
import 'package:todo_app/pages/goals_page.dart';
import 'package:todo_app/pages/habit_tracker_page.dart';
import 'package:todo_app/pages/register_page.dart';
import 'package:todo_app/pages/settings_page.dart';
import 'package:todo_app/pages/sign_in_page.dart';
import 'package:todo_app/pages/splash_page.dart';
import 'package:todo_app/pages/task_detail_page.dart';
import 'package:todo_app/routes/app_routes.dart';

void main() {
  runApp(const TodoApp());
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todo App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFFF5B00)),
        useMaterial3: true,
      ),
      initialRoute: AppRoutes.splash,
      routes: {
        AppRoutes.splash: (_) => const SplashPage(),
        AppRoutes.signIn: (_) => const SignInPage(),
        AppRoutes.register: (_) => const RegisterPage(),
        AppRoutes.home: (_) => const DashboardPage(),
        AppRoutes.details: (_) => const TaskDetailPage(),
        AppRoutes.habitTracker: (_) => const HabitTrackerPage(),
        AppRoutes.goals: (_) => const GoalsPage(),
        AppRoutes.settings: (_) => const SettingsPage(),
      },
    );
  }
}
