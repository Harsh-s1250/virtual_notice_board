import 'package:flutter/material.dart';
import 'package:virtual_notice_board/core/theme/app_theme.dart';
import 'package:virtual_notice_board/features/auth/screens/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Virtual Notice Board',

      // ✅ Using your global theme
      theme: AppTheme.lightTheme,

      // ✅ Entry screen
      home: LoginScreen(),
    );
  }
}