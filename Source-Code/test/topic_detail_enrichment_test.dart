import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:learna/data/legal_content.dart';
import 'package:learna/data/legal_detail_extras.dart';
import 'package:learna/screens/topic_detail_screen.dart';

void main() {
  test('every topic has structured enrichment content', () {
    expect(LegalDetailExtras.byTopic.length, LegalContent.topics.length);
    for (final topic in LegalContent.topics) {
      final extra = LegalDetailExtras.forTopic(topic);
      expect(extra.definitions, isNotEmpty, reason: 'Missing definitions: ${topic.id}');
      expect(extra.provisions, isNotEmpty, reason: 'Missing provisions: ${topic.id}');
      expect(extra.studentRights.length, greaterThanOrEqualTo(2),
          reason: 'Missing student rights: ${topic.id}');
      expect(extra.responsibilities.length, greaterThanOrEqualTo(2),
          reason: 'Missing responsibilities: ${topic.id}');
      expect(extra.takeaways.length, greaterThanOrEqualTo(2),
          reason: 'Missing takeaways: ${topic.id}');
    }
  });

  testWidgets('renders structured detail sections', (tester) async {
    final topic = LegalContent.byId('right-to-education')!;
    await tester.pumpWidget(MaterialApp(
      home: TopicDetailScreen(
        topic: topic,
        isBookmarked: false,
        onToggleBookmark: () {},
      ),
    ));

    expect(find.text('In simple terms'), findsOneWidget);
    expect(find.text('Key points'), findsOneWidget);
    expect(find.text('Important definitions'), findsOneWidget);
    expect(find.text('Right to education'), findsOneWidget);
    expect(find.text('Relevant legal provisions'), findsOneWidget);
    expect(find.text('Student rights'), findsOneWidget);
    expect(find.text('Responsibilities'), findsOneWidget);
    expect(find.text('Learn from real life'), findsOneWidget);
    expect(find.text('Key takeaways'), findsOneWidget);
    expect(find.text('Education is a right, not a privilege'), findsOneWidget);
    expect(find.textContaining('Provision names differ'), findsOneWidget);
    expect(find.textContaining('not legal advice'), findsOneWidget);
  });
}
