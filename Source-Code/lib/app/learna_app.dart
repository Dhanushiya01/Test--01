import 'package:flutter/material.dart';

import '../services/progress_storage.dart';
import '../widgets/app_shell.dart';
import 'theme.dart';

class LearnaApp extends StatefulWidget {
  const LearnaApp({super.key, this.store});

  final LearningProgressStore? store;

  @override
  State<LearnaApp> createState() => _LearnaAppState();
}

class _LearnaAppState extends State<LearnaApp> {
  ThemeMode _themeMode = ThemeMode.system;

  LearningProgressStore get _store =>
      widget.store ?? const InMemoryProgressStore();

  @override
  void initState() {
    super.initState();
    _loadThemeMode();
  }

  Future<void> _loadThemeMode() async {
    final mode = await _store.loadThemeMode();
    if (!mounted) return;
    setState(() => _themeMode = mode);
  }

  void _setThemeMode(ThemeMode mode) {
    setState(() => _themeMode = mode);
    _store.saveThemeMode(mode);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Learna',
      debugShowCheckedModeBanner: false,
      theme: LearnaTheme.light(),
      darkTheme: LearnaTheme.dark(),
      themeMode: _themeMode,
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.windows: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.macOS: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.linux: FadeUpwardsPageTransitionsBuilder(),
        },
      ),
      home: AppShell(
        themeMode: _themeMode,
        onThemeModeChanged: _setThemeMode,
        store: widget.store,
      ),
    );
  }
}
