import 'package:flutter/material.dart';

import '../widgets/app_shell.dart';
import 'theme.dart';

class LearnaApp extends StatefulWidget {
  const LearnaApp({super.key});

  @override
  State<LearnaApp> createState() => _LearnaAppState();
}

class _LearnaAppState extends State<LearnaApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void _setThemeMode(ThemeMode mode) {
    setState(() => _themeMode = mode);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Learna',
      debugShowCheckedModeBanner: false,
      theme: LearnaTheme.light(),
      darkTheme: LearnaTheme.dark(),
      themeMode: _themeMode,
      home: AppShell(onThemeModeChanged: _setThemeMode),
    );
  }
}
