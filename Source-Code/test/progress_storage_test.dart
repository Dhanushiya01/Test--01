import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:learna/app/learna_app.dart';
import 'package:learna/models/learning_progress.dart';
import 'package:learna/screens/search_screen.dart';
import 'package:learna/services/progress_storage.dart';

void main() {
  test('progress JSON roundtrip preserves bookmarks, searches and quiz results',
      () {
    const initial = LearningProgress();
    final progress = initial
        .recordView('right-to-education')
        .toggleBookmark('right-to-education')
        .markCompleted('right-to-education')
        .recordSearch('ragging')
        .recordSearch('privacy')
        .completePrompt('lp-01')
        .addQuizResult(5, 6, quizId: 'student-rights-quiz');

    final encoded = SharedPreferencesProgressStore.encodeProgress(progress);
    final decoded = SharedPreferencesProgressStore.decodeProgress(encoded);

    expect(decoded.recentlyViewedIds, ['right-to-education']);
    expect(decoded.bookmarkedIds, {'right-to-education'});
    expect(decoded.completedTopicIds, {'right-to-education'});
    expect(decoded.completedPromptIds, {'lp-01'});
    expect(decoded.searchHistory, ['privacy', 'ragging']);
    expect(decoded.quizResults.length, 1);
    expect(decoded.quizResults.first.quizId, 'student-rights-quiz');
    expect(decoded.bestQuizPercentageFor('student-rights-quiz'),
        closeTo(5 / 6, 0.0001));
  });

  test('invalid JSON falls back to empty progress', () {
    expect(SharedPreferencesProgressStore.decodeProgress('not-json'),
        const LearningProgress());
  });

  test('search history deduplicates case-insensitively and can be cleared', () {
    final progress = const LearningProgress()
        .recordSearch('Ragging')
        .recordSearch('ragging')
        .recordSearch('   ');
    expect(progress.searchHistory, ['ragging']);
    expect(progress.clearSearchHistory().searchHistory, isEmpty);
  });

  testWidgets('search screen records and clears history', (tester) async {
    final recorded = <String>[];
    var cleared = 0;
    await tester.pumpWidget(MaterialApp(
      home: SearchScreen(
        searchHistory: const ['privacy'],
        onRecordSearch: recorded.add,
        onClearSearchHistory: () => cleared++,
      ),
    ));

    expect(find.text('Recent searches'), findsOneWidget);
    await tester.tap(find.text('Clear history'));
    expect(cleared, 1);

    await tester.enterText(find.byType(TextField), 'ragging');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();
    expect(recorded, contains('ragging'));
  });

  testWidgets(
      'AppShell accepts injected progress store without platform plugins',
      (tester) async {
    await tester.pumpWidget(LearnaApp(
      store: InMemoryProgressStore(
        initialProgress: const LearningProgress()
            .toggleBookmark('right-to-education')
            .recordSearch('education'),
      ),
    ));
    await tester.pumpAndSettle();

    expect(find.text('Learna'), findsOneWidget);
    expect(find.text('Daily legal awareness tip'), findsOneWidget);
    expect(find.text('Continue learning'), findsOneWidget);
  });
}
