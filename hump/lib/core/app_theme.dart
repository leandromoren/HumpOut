// lib/core/app_theme.dart

import 'package:flutter/material.dart';
//Color.fromARGB(255, 236, 236, 236); 
// Color primario que usas en el tema y en SalomonBottomBar
const Color primarySeedColor = Color.fromARGB(255, 236, 236, 236); 

final ThemeData appTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: primarySeedColor,
    brightness: Brightness.light,
  ),
  useMaterial3: true,
  // Usar el color de fondo personalizado que definiste en Scaffold
  scaffoldBackgroundColor: const Color.fromARGB(255, 255, 255, 255), 
  appBarTheme: const AppBarTheme(
    elevation: 0,
    backgroundColor: Colors.transparent,
    foregroundColor: Colors.black,
  )
);