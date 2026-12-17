import 'package:flutter/material.dart';

ThemeData buildTheme(){
  return ThemeData(
    primaryColor: const Color(0xFF00897B),
    scaffoldBackgroundColor: const Color(0xFFF5F5F5),
    colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF00897B))
  );
}
