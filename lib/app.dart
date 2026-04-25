import 'package:flutter/material.dart';

import 'features/calculator/screens/calculator_page.dart';

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    const backgroundColor = Color(0xFF2B2D47);
    const accentColor = Color(0xFFFFB51F);
    final colorScheme = ColorScheme.fromSeed(
      seedColor: accentColor,
      brightness: Brightness.dark,
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculadora Lab',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: backgroundColor,
      ),
      home: const CalculatorPage(),
    );
  }
}
