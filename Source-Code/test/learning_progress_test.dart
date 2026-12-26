import 'package:flutter_test/flutter_test.dart';

import 'package:learna/models/learning_progress.dart';

void main() {
  test('recordView keeps newest first, deduplicates and caps at five', () {
    var progress = const LearningProgress();
    for (final id in ['a', 'b', 'c', 'a', 'd', 'e', 'f']) {
      progress = progress.recordView(id);
    }
    expect(progress.recentlyViewedIds, ['f', 'e', 'd', 'a', 'c']);
  });

  test('toggleBookmark adds then removes', () {
    var progress = const LearningProgress();
    progress = progress.toggleBookmark('right-to-education');
    expect(progress.bookmarkedIds, {'right-to-education'});
    progress = progress.toggleBookmark('right-to-education');
    expect(progress.bookmarkedIds, isEmpty);
  });

  test('tracks quiz results and best percentage', () {
    var progress = const LearningProgress();
    expect(progress.bestQuizPercentage, isNull);
    progress = progress
        .addQuizResult(2, 5)
        .addQuizResult(4, 5)
        .markCompleted('right-to-education');
    expect(progress.quizResults.length, 2);
    expect(progress.bestQuizPercentage, 0.8);
    expect(progress.completedTopicIds, {'right-to-education'});
  });

  test('tracks completed learning prompts', () {
    var progress = const LearningProgress();
    progress = progress.completePrompt('lp-01').completePrompt('lp-02');
    expect(progress.completedPromptIds, {'lp-01', 'lp-02'});
  });
}
