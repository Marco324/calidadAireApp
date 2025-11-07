import 'package:flutter/material.dart';

class AppTheme {
  ThemeData getTheme() => ThemeData.dark(
    useMaterial3: true,
    // colorSchemeSeed: Color.fromARGB(255, 0, 72, 255)
  ).copyWith(
    // scaffoldBackgroundColor: Colors.black,
    colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.blue, // Define el color base
    brightness: Brightness.dark, // Para modo oscuro
  ),
  );
}