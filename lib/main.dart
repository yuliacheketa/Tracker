import 'package:flutter/material.dart';
// import 'package:todo_app/pages/sign_in_page.dart';
// import 'package:todo_app/pages/register_page.dart';
// import 'package:todo_app/pages/dashboard_page.dart';
// import 'package:todo_app/pages/habit_tracker_page.dart';
// import 'package:todo_app/pages/goals_page.dart';
import 'package:todo_app/pages/settings_page.dart';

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
      // home: const SignInPage(),
      // home: const RegisterPage(),
      // home: const DashboardPage(),
      // home: const HabitTrackerPage(),
      // home: const GoalsPage(),
      home: const SettingsPage(),
    );
  }
}
