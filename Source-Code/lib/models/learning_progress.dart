class QuizResult {
  const QuizResult({
    required this.score,
    required this.total,
    this.quizId,
  });

  final int score;
  final int total;
  final String? quizId;

  double get percentage => total == 0 ? 0 : score / total;
}

class LearningProgress {
  const LearningProgress({
    this.recentlyViewedIds = const <String>[],
    this.bookmarkedIds = const <String>{},
    this.completedTopicIds = const <String>{},
    this.quizResults = const <QuizResult>[],
    this.searchHistory = const <String>[],
    this.completedPromptIds = const <String>{},
  });

  static const int maxRecentTopics = 5;
  static const int maxSearchHistory = 8;

  final List<String> recentlyViewedIds;
  final Set<String> bookmarkedIds;
  final Set<String> completedTopicIds;
  final List<QuizResult> quizResults;
  final List<String> searchHistory;
  final Set<String> completedPromptIds;

  LearningProgress copyWith({
    List<String>? recentlyViewedIds,
    Set<String>? bookmarkedIds,
    Set<String>? completedTopicIds,
    List<QuizResult>? quizResults,
    List<String>? searchHistory,
    Set<String>? completedPromptIds,
  }) {
    return LearningProgress(
      recentlyViewedIds: recentlyViewedIds ?? this.recentlyViewedIds,
      bookmarkedIds: bookmarkedIds ?? this.bookmarkedIds,
      completedTopicIds: completedTopicIds ?? this.completedTopicIds,
      quizResults: quizResults ?? this.quizResults,
      searchHistory: searchHistory ?? this.searchHistory,
      completedPromptIds: completedPromptIds ?? this.completedPromptIds,
    );
  }

  LearningProgress recordView(String topicId) {
    final updated = <String>[
      topicId,
      ...recentlyViewedIds.where((id) => id != topicId),
    ].take(maxRecentTopics).toList(growable: false);
    return copyWith(recentlyViewedIds: updated);
  }

  LearningProgress toggleBookmark(String topicId) {
    final updated = Set<String>.from(bookmarkedIds);
    if (!updated.remove(topicId)) {
      updated.add(topicId);
    }
    return copyWith(bookmarkedIds: Set<String>.unmodifiable(updated));
  }

  LearningProgress markCompleted(String topicId) =>
      copyWith(completedTopicIds: {...completedTopicIds, topicId});

  LearningProgress addQuizResult(
    int score,
    int total, {
    String? quizId,
  }) =>
      copyWith(quizResults: [
        ...quizResults,
        QuizResult(score: score, total: total, quizId: quizId),
      ]);

  LearningProgress recordSearch(String query) {
    final clean = query.trim();
    if (clean.isEmpty) return this;
    final updated = <String>[
      clean,
      ...searchHistory
          .where((item) => item.toLowerCase() != clean.toLowerCase()),
    ].take(maxSearchHistory).toList(growable: false);
    return copyWith(searchHistory: updated);
  }

  LearningProgress clearSearchHistory() =>
      copyWith(searchHistory: const <String>[]);

  LearningProgress completePrompt(String promptId) => copyWith(
        completedPromptIds: {...completedPromptIds, promptId},
      );

  double? bestQuizPercentageFor(String quizId) {
    final results = quizResults.where((result) => result.quizId == quizId);
    if (results.isEmpty) return null;
    var best = 0.0;
    for (final result in results) {
      if (result.percentage > best) best = result.percentage;
    }
    return best;
  }

  double? get bestQuizPercentage {
    if (quizResults.isEmpty) return null;
    var best = 0.0;
    for (final result in quizResults) {
      if (result.percentage > best) best = result.percentage;
    }
    return best;
  }
}
