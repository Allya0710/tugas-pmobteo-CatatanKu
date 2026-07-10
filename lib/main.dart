// main.dart
// Menerapkan: Arsitektur Flutter (Widget Tree), MaterialApp, Theming,
// serta Navigation (routing) antar halaman.

import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const CatatanKuApp());
}

class CatatanKuApp extends StatelessWidget {
  const CatatanKuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CatatanKu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF6750A4),
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF6750A4),
        brightness: Brightness.dark,
      ),
      themeMode: ThemeMode.system,
      home: const HomeScreen(),
    );
  }
}
