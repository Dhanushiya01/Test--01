import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:learna/data/legal_content.dart';
import 'package:learna/screens/topic_detail_screen.dart';

void main() {
  testWidgets('topic detail shows sources, remedies, related topics and completion',
      (tester) async {
    var completed = 0;
    final topic = LegalContent.byId('right-to-education')!;
    await tester.pumpWidget(MaterialApp(
      home: TopicDetailScreen(
        topic: topic,
        isBookmarked: false,
        onToggleBookmark: () {},
        onMarkCompleted: () => completed++,
      ),
    ));

    expect(find.text('What to do if a right is violated'), findsOneWidget);
    expect(find.text('Official references'), findsOneWidget);
    expect(find.text('Related topics'), findsOneWidget);
    expect(find.text('Mark as completed'), findsOneWidget);

    await tester.tap(find.text('Mark as completed'));
    expect(completed, 1);
  });

  test('every topic resolves official sources and related topics', () {
    for (final topic in LegalContent.topics) {
      expect(LegalContent.sourcesFor(topic), isNotEmpty, reason: topic.id);
      expect(LegalContent.relatedTopicsFor(topic).length, 3, reason: topic.id);
      expect(LegalContent.remediesFor(topic).length, greaterThanOrEqualTo(3),
          reason: topic.id);
    }
    expect(LegalContent.dailyTipFor(DateTime(2026, 12, 24)), isNotEmpty);
  });
}
