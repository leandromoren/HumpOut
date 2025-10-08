import 'package:flutter/material.dart';
import 'core/app_theme.dart'; 
import 'screens/main_screen.dart';

void main() {
  runApp(const PostureApp());
}

class PostureApp extends StatelessWidget {
  const PostureApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Posture Track',
      theme: appTheme, 
      debugShowCheckedModeBanner: false,
      home: const MainScreen(),
    );
  }
}