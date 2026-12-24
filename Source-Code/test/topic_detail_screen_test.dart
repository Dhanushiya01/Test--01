import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:learna/data/legal_content.dart';
import 'package:learna/models/topic.dart';
import 'package:learna/screens/topic_detail_screen.dart';
import 'package:learna/screens/topics_screen.dart';

void main() {
  final topic = LegalContent.byId('right-to-education')!;

  Widget wrap(Widget child) => MaterialApp(home: child);

  testWidgets('renders explanation, key points, example and related terms',
      (tester) async {
    await tester.pumpWidget(wrap(TopicDetailScreen(
      topic: topic,
      isBookmarked: false,
      onToggleBookmark: () {},
    )));

    expect(find.text(topic.title), findsOneWidget);
    expect(find.text('In simple terms'), findsOneWidget);
    expect(find.text(topic.explanation), findsOneWidget);
    expect(find.text('Key points'), findsOneWidget);
    for (final point in topic.keyPoints) {
      expect(find.text(point), findsOneWidget);
    }
    expect(find.text(topic.exampleTitle), findsOneWidget);
    expect(find.text(topic.exampleBody), findsOneWidget);
    expect(find.text('Related terms'), findsOneWidget);
    expect(find.text('Due process'), findsOneWidget);
    expect(find.textContaining('not legal advice'), findsOneWidget);
  });

  testWidgets('bookmark action reflects state and calls callback', (tester) async {
    var toggles = 0;
    var bookmarked = false;

    await tester.pumpWidget(wrap(StatefulBuilder(
      builder: (context, setState) => TopicDetailScreen(
        topic: topic,
        isBookmarked: bookmarked,
        onToggleBookmark: () {
          toggles++;
          setState(() => bookmarked = !bookmarked);
        },
      ),
    )));

    expect(find.byTooltip('Bookmark topic'), findsOneWidget);
    await tester.tap(find.byTooltip('Bookmark topic'));
    await tester.pump();

    expect(toggles, 1);
    expect(find.byTooltip('Remove bookmark'), findsOneWidget);
    expect(find.byIcon(Icons.bookmark), findsOneWidget);
  });

  testWidgets('navigates from Topics to topic detail and back', (tester) async {
    await tester.pumpWidget(wrap(const TopicsScreen()));

    await tester.tap(find.text('The Right to Education'));
    await tester.pumpAndSettle();

    expect(find.text('Key points'), findsOneWidget);
    expect(find.text(topic.explanation), findsOneWidget);

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();

    expect(find.text('Explore legal awareness'), findsOneWidget);
  });
}
