import 'package:flutter/material.dart';
import 'package:hump/screens/splash_screen.dart';
import 'core/app_theme.dart'; 

void main() {
  runApp(const PostureApp());
}

class PostureApp extends StatelessWidget {
  const PostureApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hump Out',
      theme: appTheme, 
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}