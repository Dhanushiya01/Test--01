import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:learna/data/legal_content.dart';
import 'package:learna/models/topic.dart';
import 'package:learna/screens/topics_screen.dart';
import 'package:learna/widgets/topic_card.dart';

void main() {
  testWidgets('filters topics by category', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: TopicsScreen()));

    expect(find.byType(TopicCard), findsNWidgets(LegalContent.topics.length));
    expect(find.text('The Right to Education'), findsOneWidget);
    expect(find.text('The Rule of Law'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Student Rights'));
    await tester.pumpAndSettle();

    expect(find.byType(TopicCard),
        findsNWidgets(LegalContent.byCategory(TopicCategory.studentRights).length));
    expect(find.text('The Right to Education'), findsOneWidget);
    expect(find.text('The Rule of Law'), findsNothing);

    await tester.tap(find.widgetWithText(ChoiceChip, 'All'));
    await tester.pumpAndSettle();

    expect(find.byType(TopicCard), findsNWidgets(LegalContent.topics.length));
  });
}
