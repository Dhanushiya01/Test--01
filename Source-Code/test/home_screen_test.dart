import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:learna/data/legal_content.dart';
import 'package:learna/models/learning_progress.dart';
import 'package:learna/screens/home_screen.dart';

void main() {
  testWidgets('shows welcome, progress, quick navigation, featured and recent',
      (tester) async {
    final navigated = <int>[];
    await tester.pumpWidget(MaterialApp(
      home: HomeScreen(
        onNavigateToTab: navigated.add,
        progress: const LearningProgress(),
      ),
    ));

    expect(find.text('Welcome to Learna'), findsOneWidget);
    expect(find.text('Your learning progress'), findsOneWidget);
    expect(find.text('0 of ${LegalContent.topics.length} topics explored'),
        findsOneWidget);
    expect(find.text('Quick navigation'), findsOneWidget);
    expect(find.text('Featured legal topics'), findsOneWidget);
    expect(find.text('Recently viewed'), findsOneWidget);
    expect(find.textContaining('Topics you open will appear here'), findsOneWidget);
    expect(find.text('The Right to Education'), findsOneWidget);
    expect(find.text('1 saved'), findsNothing);

    await tester.tap(find.text('Explore topics'));
    expect(navigated, [1]);
  });

  testWidgets('reflects recently viewed topics and bookmarks', (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: HomeScreen(
        progress: const LearningProgress(
          recentlyViewedIds: ['right-to-education'],
          bookmarkedIds: {'right-to-education'},
          quizResults: [QuizResult(score: 3, total: 4)],
        ),
      ),
    ));

    expect(find.text('1 of ${LegalContent.topics.length} topics explored'),
        findsOneWidget);
    expect(find.text('1 saved'), findsOneWidget);
    expect(find.text('1 quiz'), findsOneWidget);
    expect(find.text('Best 75%'), findsOneWidget);
    expect(find.byType(ListTile), findsOneWidget);
    expect(find.descendant(
      of: find.byType(ListTile),
      matching: find.text('The Right to Education'),
    ), findsOneWidget);
  });
}
