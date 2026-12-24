class QuizResult {
  const QuizResult({required this.score, required this.total});

  final int score;
  final int total;

  double get percentage => total == 0 ? 0 : score / total;
}

class LearningProgress {
  const LearningProgress({
    this.recentlyViewedIds = const <String>[],
    this.bookmarkedIds = const <String>{},
    this.completedTopicIds = const <String>{},
    this.quizResults = const <QuizResult>[],
  });

  static const int maxRecentTopics = 5;

  final List<String> recentlyViewedIds;
  final Set<String> bookmarkedIds;
  final Set<String> completedTopicIds;
  final List<QuizResult> quizResults;

  LearningProgress copyWith({
    List<String>? recentlyViewedIds,
    Set<String>? bookmarkedIds,
    Set<String>? completedTopicIds,
    List<QuizResult>? quizResults,
  }) {
    return LearningProgress(
      recentlyViewedIds: recentlyViewedIds ?? this.recentlyViewedIds,
      bookmarkedIds: bookmarkedIds ?? this.bookmarkedIds,
      completedTopicIds: completedTopicIds ?? this.completedTopicIds,
      quizResults: quizResults ?? this.quizResults,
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

  LearningProgress addQuizResult(int score, int total) =>
      copyWith(quizResults: [...quizResults, QuizResult(score: score, total: total)]);

  double? get bestQuizPercentage {
    if (quizResults.isEmpty) return null;
    var best = 0.0;
    for (final result in quizResults) {
      if (result.percentage > best) best = result.percentage;
    }
    return best;
  }
}
