import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/learning_progress.dart';

abstract class LearningProgressStore {
  const LearningProgressStore();

  Future<LearningProgress> loadProgress();
  Future<void> saveProgress(LearningProgress progress);
  Future<ThemeMode> loadThemeMode() async => ThemeMode.system;
  Future<void> saveThemeMode(ThemeMode mode) async {}
}

class InMemoryProgressStore extends LearningProgressStore {
  const InMemoryProgressStore(
      {this.initialProgress = const LearningProgress()});

  final LearningProgress initialProgress;

  @override
  Future<LearningProgress> loadProgress() async => initialProgress;

  @override
  Future<void> saveProgress(LearningProgress progress) async {}
}

class SharedPreferencesProgressStore extends LearningProgressStore {
  const SharedPreferencesProgressStore();

  static const String progressKey = 'learna.progress.v1';
  static const String themeKey = 'learna.theme_mode.v1';

  @override
  Future<LearningProgress> loadProgress() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(progressKey);
      if (raw == null) return const LearningProgress();
      return decodeProgress(raw);
    } catch (_) {
      return const LearningProgress();
    }
  }

  @override
  Future<void> saveProgress(LearningProgress progress) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(progressKey, encodeProgress(progress));
    } catch (_) {}
  }

  static String encodeProgress(LearningProgress progress) => jsonEncode({
        'recentlyViewedIds': progress.recentlyViewedIds,
        'bookmarkedIds': progress.bookmarkedIds.toList(),
        'completedTopicIds': progress.completedTopicIds.toList(),
        'searchHistory': progress.searchHistory,
        'completedPromptIds': progress.completedPromptIds.toList(),
        'quizResults': [
          for (final result in progress.quizResults)
            {
              'score': result.score,
              'total': result.total,
              if (result.quizId != null) 'quizId': result.quizId,
            },
        ],
      });

  static LearningProgress decodeProgress(String raw) {
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) return const LearningProgress();

      final recentlyViewed = _stringList(decoded['recentlyViewedIds']);
      final bookmarked = _stringSet(decoded['bookmarkedIds']);
      final completed = _stringSet(decoded['completedTopicIds']);
      final searchHistory = _stringList(decoded['searchHistory']);
      final completedPromptIds = _stringSet(decoded['completedPromptIds']);
      final quizResults = <QuizResult>[];
      final rawResults = decoded['quizResults'];
      if (rawResults is List) {
        for (final item in rawResults) {
          if (item is! Map<String, dynamic>) continue;
          final score = item['score'];
          final total = item['total'];
          if (score is int && total is int && total > 0) {
            quizResults.add(QuizResult(
              score: score,
              total: total,
              quizId:
                  item['quizId'] is String ? item['quizId'] as String : null,
            ));
          }
        }
      }
      return LearningProgress(
        recentlyViewedIds: recentlyViewed,
        bookmarkedIds: bookmarked,
        completedTopicIds: completed,
        quizResults: quizResults,
        searchHistory: searchHistory,
        completedPromptIds: completedPromptIds,
      );
    } catch (_) {
      return const LearningProgress();
    }
  }

  @override
  Future<ThemeMode> loadThemeMode() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return switch (prefs.getString(themeKey)) {
        'light' => ThemeMode.light,
        'dark' => ThemeMode.dark,
        _ => ThemeMode.system,
      };
    } catch (_) {
      return ThemeMode.system;
    }
  }

  @override
  Future<void> saveThemeMode(ThemeMode mode) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final value = switch (mode) {
        ThemeMode.light => 'light',
        ThemeMode.dark => 'dark',
        ThemeMode.system => 'system',
      };
      await prefs.setString(themeKey, value);
    } catch (_) {}
  }

  static List<String> _stringList(Object? value) => value is List
      ? value.whereType<String>().toList(growable: false)
      : const <String>[];

  static Set<String> _stringSet(Object? value) =>
      Set<String>.unmodifiable(_stringList(value));
}
